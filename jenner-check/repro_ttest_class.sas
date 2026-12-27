/* Simulated rows with the variable names from hr_employee_attrition.sas (100 rows). */
data work.turnover_raw;
  call streaminit(2024);
  do i = 1 to 100;
    left = (i > 70);
    if left then satisfaction_level = round(min(max(rand('normal', 0.45, 0.2), 0.05), 1), 0.01);
    else satisfaction_level = round(min(max(rand('normal', 0.65, 0.2), 0.05), 1), 0.01);
    output;
  end;
  drop i;
run;

title 'As written: no CLASS statement (one-sample test of H0: mean = 0)';
proc ttest data=work.turnover_raw alpha=0.05;
  var satisfaction_level;
run;

title 'With class left: two-sample test of left=0 vs left=1';
proc ttest data=work.turnover_raw alpha=0.05;
  class left;
  var satisfaction_level;
run;
