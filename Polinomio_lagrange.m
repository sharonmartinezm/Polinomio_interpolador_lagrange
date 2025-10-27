% Interpolación de Lagrange y gráfica con paso de 0.4
clear; clc;

% Datos
x = [30 50 70 110 210];
y = [983 1045 1083 1137 1311];

% Polinomio de Lagrange (simbólico) y su expansión
syms t
n = numel(x);
P = sym(0);
for i = 1:n
    Li = sym(1);
    for j = 1:n
        if j ~= i
            Li = Li * (t - x(j)) / (x(i) - x(j));
        end
    end
    P = P + y(i)*Li;
end
P = expand(P);                    % Polinomio expandido
Pc = vpa(P,12);                   % Versión decimal legible

% Mostrar polinomio
disp('Polinomio de Lagrange P(t) (forma expandida):');
pretty(P)                          % forma exacta (fracciones)
fprintf('\nP(t) en decimal (≈):\n%s\n\n', char(Pc));

% Coeficientes para evaluar (de mayor a menor grado)
coef = sym2poly(P);               % también se podrían usar en polyval

% Malla con paso 0.4 en x
xmin = min(x); xmax = max(x);
xx = xmin:0.4:xmax;
yy = double(subs(P, t, xx));

% Gráfica
figure; 
plot(xx, yy, 'LineWidth', 1.8); hold on;
plot(x, y, 'o', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
grid on; xlabel('x (presión)'); ylabel('f(x) (°C)');
title('Polinomio interpolador de Lagrange y datos observados');
legend('Interpolación', 'Datos','Location','northwest');

% Verificación exacta en los nodos
y_check = double(subs(P, t, x));
fprintf('Verificación en nodos (debe coincidir con y):\n');
disp([x.' y.' y_check.']);