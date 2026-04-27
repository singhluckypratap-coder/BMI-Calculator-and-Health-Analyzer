// BMI Calculator & Health Analyzer
// Purpose: Calculate BMI and visualize health status
// Version: Scilab 2026 Compatible

clear; clc; clf();

// 1. User Input
disp("--- BMI Calculator & Health Analyzer ---");
height = input("Enter your height in meters (e.g., 1.75): ");
weight = input("Enter your weight in kg (e.g., 70): ");
age    = input("Enter your age: ");

// 2. BMI Calculation
bmi = weight / (height^2);

// 3. Classification
if bmi < 18.5 then
    status = "Underweight";
    col_idx = 5; // Blue
elseif bmi >= 18.5 & bmi < 25 then
    status = "Normal";
    col_idx = 3; // Green
elseif bmi >= 25 & bmi < 30 then
    status = "Overweight";
    col_idx = 6; // Yellow
else
    status = "Obese";
    col_idx = 2; // Red
end

// Display Result
printf("\n--- Results ---\n");
printf("Your BMI: %.2f\n", bmi);
printf("Category: %s\n", status);

// 4. Graphical Visualization
// Set up plotting area
scf(); // Create new figure
a = gca(); // Get current axes
a.title.text = "BMI Health Analyzer Classification";
a.x_label.text = "BMI Value";
a.y_label.text = "Classification Range";
a.data_bounds = [10, 0; 40, 1]; // Set X and Y axis limits

// Draw Background Colored Rectangles (Zones)
// xfrect(x, y, width, height)
// Underweight (10 to 18.5)
xfrect(10, 1, 8.5, 1); a.children($).fill_mode = "on"; a.children($).background = 5; 
// Normal (18.5 to 25)
xfrect(18.5, 1, 6.5, 1); a.children($).fill_mode = "on"; a.children($).background = 3;
// Overweight (25 to 30)
xfrect(25, 1, 5, 1);    a.children($).fill_mode = "on"; a.children($).background = 6;
// Obese (30 to 40)
xfrect(30, 1, 10, 1);   a.children($).fill_mode = "on"; a.children($).background = 2;

// Plot user BMI as a red dot
// We plot at y=0.5 (center of the colored band)
plot(bmi, 0.5, 'o', 'markerSize', 10, 'markerFaceColor', 'white', 'markerEdgeColor', 'black');

// Add Grid and Aesthetics
xgrid(1);
legend(["User BMI"]);
