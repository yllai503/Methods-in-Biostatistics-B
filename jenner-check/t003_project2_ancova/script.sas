libname proj ".";

data proj.covid_immune;
  input id age gender peakDiseaseSeverity daysPSO SpikeIgG SpikeIgA no race ethnicity;
datalines;
1 50 1 2 6 87.9 18.9 1 1 1
1 50 1 2 16 80.8 45.6 1 1 1
2 30 1 1 29 65.2 21.8 1 1 1
3 39 1 3 40 162.7 47.4 1 1 1
3 39 1 3 49 154.9 11.8 1 1 1
4 43 1 3 12 78.1 27.5 1 1 1
5 60 2 3 14 148.2 10.2 1 1 1
5 60 2 3 19 144.3 27.8 1 1 1
6 64 1 1 34 47.3 16.4 1 1 1
7 48 2 3 18 59.2 39.9 1 1 1
8 30 1 3 22 37.8 36.7 1 1 1
8 30 1 3 31 105.5 30.8 1 1 1
9 57 1 1 13 39.4 25.0 1 1 1
10 73 1 1 39 49.0 39.7 1 1 1
10 73 1 1 33 45.2 25.3 1 1 1
11 78 1 2 20 98.6 24.2 1 1 1
12 28 1 3 22 40.0 41.3 1 1 1
12 28 1 3 31 35.2 36.1 1 1 1
13 26 2 3 25 124.3 3.9 1 1 1
14 72 1 2 28 97.2 20.2 1 1 1
15 35 1 2 28 29.2 41.1 1 1 1
16 70 2 3 25 80.1 34.5 1 1 1
17 34 1 2 14 90.5 1.6 1 1 1
18 41 1 3 3 128.5 8.1 1 1 1
19 64 2 3 23 219.7 26.3 1 1 1
19 64 2 3 16 73.5 23.4 1 1 1
20 50 2 3 28 205.2 4.1 1 1 1
21 53 1 1 10 56.2 17.7 1 1 1
22 25 1 1 12 11.6 31.1 1 1 1
22 25 1 1 17 31.9 43.8 1 1 1
23 34 2 3 19 187.2 24.2 1 1 1
23 34 2 3 20 82.4 42.6 1 1 1
24 55 2 2 8 87.6 37.3 1 1 1
25 58 1 2 16 118.4 47.6 1 1 1
26 34 2 3 37 287.8 15.6 1 1 1
26 34 2 3 18 62.0 35.1 1 1 1
27 35 2 2 17 26.8 17.2 1 1 1
28 76 1 1 28 43.9 37.3 1 1 1
29 58 1 1 25 41.3 39.7 1 1 1
30 37 2 2 25 16.4 22.9 1 1 1
30 37 2 2 35 142.1 11.8 1 1 1
31 37 2 1 16 36.1 24.7 1 1 1
32 55 1 3 25 117.2 33.4 1 1 1
32 55 1 3 37 114.3 39.3 1 1 1
33 36 2 1 24 136.1 36.4 1 1 1
34 72 2 2 13 108.4 9.3 1 1 1
35 34 1 1 32 62.6 41.5 1 1 1
35 34 1 1 43 54.4 33.2 1 1 1
36 60 1 2 11 135.3 36.6 1 1 1
36 60 1 2 19 73.7 26.8 1 1 1
37 80 2 1 16 58.0 25.6 1 1 1
38 41 2 3 29 126.5 41.9 1 1 1
38 41 2 3 16 136.2 23.4 1 1 1
39 77 2 3 11 64.7 27.1 1 1 1
39 77 2 3 46 60.7 39.0 1 1 1
40 74 1 3 14 82.5 7.9 1 1 1
41 60 1 3 23 81.9 24.6 1 1 1
42 40 1 1 20 25.5 3.1 1 1 1
43 60 2 1 7 18.1 25.8 1 1 1
44 69 1 3 31 157.6 25.9 1 1 1
45 69 1 2 19 166.4 10.9 1 1 1
45 69 1 2 41 62.0 7.7 1 1 1
46 53 2 1 7 26.8 11.4 1 1 1
47 74 1 2 26 47.2 8.0 1 1 1
48 39 2 1 9 22.6 49.5 1 1 1
48 39 2 1 27 72.6 8.9 1 1 1
49 46 2 2 15 52.6 18.9 1 1 1
50 53 2 2 4 57.5 19.8 1 1 1
50 53 2 2 46 73.2 4.2 1 1 1
51 30 1 1 20 29.3 2.9 1 1 1
52 73 2 1 30 84.7 47.4 1 1 1
53 59 1 2 39 53.0 25.2 1 1 1
53 59 1 2 33 100.0 34.7 1 1 1
54 42 1 2 8 57.5 40.3 1 1 1
55 29 1 1 10 23.7 28.1 1 1 1
56 27 1 2 18 73.0 47.0 1 1 1
56 27 1 2 23 69.1 46.7 1 1 1
57 58 2 3 21 139.0 22.8 1 1 1
58 42 1 3 4 82.8 1.9 1 1 1
59 57 1 3 18 95.1 46.8 1 1 1
60 67 2 1 37 80.9 25.8 1 1 1
;
run;

proc sort data = proj.covid_immune out= proj2;
 by id daysPSO;
 run;

/*Some participants were measured more than one time. Use only the FIRST measurement 
for each participant, that is, lowest days post symptom onset. This ensures that our 
observations are independent, and focuses the analysis on early disease.*/

/* cause troble: some patients have same daysPSO with different observations
 proc sql;
 create table proj2a as
 select id, age, peakDiseaseSeverity, gender, log(spikeigg) as logSpikeIgG, SpikeIgG, daysPSO 
 from (
   select id as idd, min(daysPSO) as daysPSO1
   from proj2 group by id) as p 
 inner join proj2 on p.idd = proj2.id and p.daysPSO1 = proj2.daysPSO;*/
 
 /*Not working code*/
 /*
 proc sql;
 create table proj2a as
 select id, peakDiseaseSeverity, gender, log(spikeigg) as logSpikeIgG, daysPSO 
 from proj2
 where daysPSO = (
 select min(daysPSO)
 from proj2 as p where p.id = proj2.id)
 ;
 */



/*Determine the sample that has non-missing values for all variables of interest.*/
data proj2a;
 set proj2;
 by id daysPSO;
 if first.id;
 drop spikeIgA no race ethnicity;
 run;

data proj2b;
 set proj2a;
 if nmiss(of _numeric_)> 0 then delete;
 logSpikeIgG = log(SpikeIgG);
 run;

/*Check distributions of variables for outliers*/



/**Table 1**/

proc means data=proj2b n mean std min max maxdec=1;
var age SpikeIgG daysPSO;
class peakDiseaseSeverity;
run;

proc means data=proj2b n mean std min max maxdec=1;
var age SpikeIgG daysPSO;
run;

proc sort data=proj2b;
by peakDiseaseSeverity;
run;

proc freq data=proj2b;
tables gender*peakDiseaseSeverity/ CHISQ fisher nopercent norow;
run;

proc anova data=proj2b;
 class peakDiseaseSeverity;
 model age = peakDiseaseSeverity;
 run;

proc npar1way data=proj2b;
 class peakDiseaseSeverity;
 var SpikeIgG;
 run; 

proc anova data=proj2b;
 class peakDiseaseSeverity;
 model daysPSO = peakDiseaseSeverity;
 run; 

/*Trying to fit ANCOVA*/

proc glm data=proj2b;
      class peakDiseaseSeverity;
      model logSpikeIgG = peakDiseaseSeverity / solution ;
	  estimate "mu1" intercept 1 peakDiseaseSeverity 1 0 0;
	  estimate "mu2" intercept 1 peakDiseaseSeverity 0 1 0;
	  estimate "mu3" intercept 1 peakDiseaseSeverity 0 0 1;
	  contrast "tau1 - tau2" peakDiseaseSeverity 1 -1 0;
	  contrast "tau2 - tau3" peakDiseaseSeverity 0 1 -1;
	  contrast "tau1 - tau3" peakDiseaseSeverity 1 0 -1;
run;

proc corr data=proj2b;
var logSpikeIgG daysPSO ;
run;

data proj2c;
 set proj2b;
 peakDiseaseSeverity_new = put(peakDiseaseSeverity,3.);
 drop peakDiseaseSeverity;
 rename peakDiseaseSeverity_new = peakDiseaseSeverity;
 if peakDiseaseSeverity = 1 then peakDiseaseSeveritynew = "A";
 if peakDiseaseSeverity = 2 then peakDiseaseSeveritynew = "B";
 if peakDiseaseSeverity = 3 then peakDiseaseSeveritynew = "C";
 run;

proc sgplot data=proj2c;
    reg y=logSpikeIgG x=daysPSO / group = peakDiseaseSeveritynew;
run;

 proc glm data=proj2b;
      class peakDiseaseSeverity gender;
      model logSpikeIgG = peakDiseaseSeverity|daysPSO gender|daysPSO / solution;
   run;

/*The main result should be based on a two-way ANCOVA model, with peak disease severity 
and gender as the factors and days since symptom onset (daysPSO) as a covariate. 
Comparison among the levels of peak disease severity should use adjusted means 
(LSMEANS in SAS) and test for differences among the disease severity categories using a 
multiple comparison method such as Tukey HSD.*/

proc glm data=proj2b;
	class peakDiseaseSeverity gender;
	model logSpikeIgG = peakDiseaseSeverity gender peakDiseaseSeverity*gender daysPSO daysPSO*peakDiseaseSeverity daysPSO*gender/ solution;
	lsmeans peakDiseaseSeverity / stderr pdiff adjust=tukey;
run;

/*When fitting ANOVA/ANCOVA models, check for interactions. Drop interactions if they appear 
to be unimportant. daysPSO*gender p = .101*/

proc glm data=proj2b;
	class peakDiseaseSeverity gender;
	model logSpikeIgG = peakDiseaseSeverity gender daysPSO / solution;
	means peakDiseaseSeverity;
	lsmeans peakDiseaseSeverity / stderr pdiff cl adjust=tukey;
run;


proc glm data=proj2b;
	class peakDiseaseSeverity gender;
	model logSpikeIgG = peakDiseaseSeverity gender daysPSO peakDiseaseSeverity*gender/ solution;
	means peakDiseaseSeverity*gender / tukey;
	lsmeans peakDiseaseSeverity*gender / stderr pdiff cl adjust=tukey;
run;


/*Conduct model diagnostics to check that model assumptions are reasonably met and check 
for outliers.*/

proc glm data=proj2b;
 class peakDiseaseSeverity gender;
 model logSpikeIgG = peakDiseaseSeverity gender daysPSO/ solution;
 lsmeans peakDiseaseSeverity / stderr pdiff cl adjust=tukey;
 OUTPUT OUT = pred p=ybar r=resid;
 run;

/*
Let's do some diagnostic plots:
*/

