% --- نظام تصفية ومعالجة إشارات الشبكات (MATLAB Signal Filter) ---
clear; clc; close all;

%% 1. توليد الإشارة اللاسلكية النظيفة (Clean Wireless Signal)
Fs = 1000;                    % تردد أخذ العينات = 1000 Hz
t = 0:1/Fs:1-1/Fs;            % المحور الزمني لمدة ثانية واحدة
f_signal = 5;                 % تردد إشارة البيانات النظيفة = 5 Hz
clean_signal = sin(2*pi*f_signal*t); 

%% 2. إضافة الضوضاء والتشويش عالي التردد (High-Frequency Network Noise)
noise = 0.5*sin(2*pi*120*t) + 0.3*randn(size(t)); 
noisy_signal = clean_signal + noise; % الإشارة المشوشة المستلمة

%% 3. تصميم الفلتر الرقمي المتقدم (Low-Pass Filter Design)
fc = 15;                      % تردد القطع = 15 Hz
[b, a] = butter(6, fc/(Fs/2), 'low'); % تصميم فلتر بتروورث من الدرجة السادسة

%% 4. تطبيق الفلتر وفصل الضوضاء (Signal Filtering)
filtered_signal = filter(b, a, noisy_signal);

%% 5. عرض النتائج والرسوم البيانية للمقارنة
figure('Name', 'Network Signal Filtering Report', 'NumberTitle', 'off');

% رسم الإشارة المشوشة
subplot(3,1,1);
plot(t, noisy_signal, 'r', 'LineWidth', 1.2);
title('1. Noisy Network Signal (الإشارة اللاسلكية المستقبلة مع التشويش العالي)');
xlabel('Time (Seconds)'); ylabel('Amplitude'); grid on;

% رسم الإشارة النظيفة
subplot(3,1,2);
plot(t, clean_signal, 'b', 'LineWidth', 1.5);
title('2. Original Clean Signal (إشارة البيانات النظيفة الأصلية قبل التشويش)');
xlabel('Time (Seconds)'); ylabel('Amplitude'); grid on;

% رسم الإشارة بعد التصفية
subplot(3,1,3);
plot(t, filtered_signal, 'g', 'LineWidth', 1.5);
title('3. Filtered Stable Signal (الإشارة المصفاة المستقرة بعد إزالة الضوضاء)');
xlabel('Time (Seconds)'); ylabel('Amplitude'); grid on;

disp('✅ تم تنفيذ تصفية الإشارة بنجاح، وفصل الضوضاء عالية التردد لضمان استقرار نقل البيانات.');