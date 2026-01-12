
@feature_open_create_new_job_opening
Feature: OpenCreateNewJobOpeningFor

  Background: 
    Given the user is on the Job Opening screen

  @open-create-job-opening-form
  Scenario Outline: Open Create New Job Opening Form
    When the user locates the Add Job Opening button
    And the user clicks on the Add Job Opening button
    Then the Create New Job Opening form is displayed
    And the form contains fields for job title, description, requirements, and other relevant information
    And the form displays Save and Cancel buttons

    Examples:
      |   |
      |   |

  @verify_create_job_opening_form
  Scenario Outline: Open Create New Job Opening Form
    When the user clicks on the Add Job Opening button to open the form
    Then the form should include mandatory fields such as Job Title, Job Description, and Job Requirements
    And each mandatory field should be clearly marked with an asterisk

  Examples:
    | Job Title | Job Description | Job Requirements |
    | Developer  | Responsible for developing applications | Experience in Java and Spring Framework |

  @job-opening-creation
  Scenario Outline: Open Create New Job Opening Form
    Given the user fills in the Job Title field with "<job_title>"
    And the user fills in the Job Description field with "<job_description>"
    And the user fills in the Job Requirements field with "<job_requirements>"
    When the user clicks on the Save button
    Then the system processes the job opening creation
    And a success message is displayed confirming the job opening has been created
    And the new job opening appears in the Job Opening list

    Examples:
      | job_title           | job_description                                                 | job_requirements                                      |
      | Software Engineer    | Responsible for developing and maintaining software applications.| Bachelor's degree in Computer Science, 3+ years of experience in software development. |

  @cancel_button_functionality
  Scenario Outline: Open Create New Job Opening Form
    Given the user fills in the Job Title field with "<job_title>"
    When the user clicks the Cancel button
    Then the Create New Job Opening form closes
    And no data is saved
    And the user is returned to the Job Opening screen

    Examples:
      | job_title         |
      | Software Engineer  |

  @job-opening-data-retention
  Scenario Outline: Open Create New Job Opening Form
    Given the user fills in the Job Title field with "<job_title>"
    When the user navigates away from the form to another screen
    And the user returns to the Create New Job Opening form
    Then the Job Title field retains the previously entered data
    And other fields are empty, as expected

    Examples:
      | job_title         |
      | Software Engineer  |

@optional-fields-empty
Scenario Outline: Open Create New Job Opening Form
  Given the user fills in the Job Title field with "<job_title>"
  And the user leaves the optional fields empty
  When the user clicks on the Save button
  Then the system processes the job opening creation successfully
  And a success message is displayed confirming the job opening has been created

  Examples:
    | job_title           |
    | Software Engineer    |

@valid_job_opening
Scenario Outline: Open Create New Job Opening Form
  Given the user fills in the Job Title field with "<job_title>"
  And the user fills in the Job Description field with "<job_description>"
  And the user fills in the Job Requirements field with "<job_requirements>"
  And the user fills in optional fields with "<optional_fields>"
  When the user clicks the Save button
  Then the system processes the job opening creation successfully
  And a success message is displayed confirming the job opening has been created

  Examples:
    | job_title            | job_description                                                                                                                                       | job_requirements                                                                                                                                                     | optional_fields                    |
    | Software Engineer     | Responsible for developing and maintaining software applications. Collaborate with cross-functional teams to define, design, and ship new features. Ensure the performance, quality, and responsiveness of applications. | Bachelor's degree in Computer Science or related field. 3+ years of experience in software development. Proficiency in programming languages such as Java, Python, or C#. Strong problem-solving skills. | Remote work option available. Flexible working hours. |

@valid-job-opening
Scenario Outline: Open Create New Job Opening Form
  Given the user fills in the Job Title field with a valid title "<job_title>"
  And the user fills in the Job Description field with a valid description "<job_description>"
  And the user leaves all optional fields empty
  When the user clicks on the Save button
  Then the system processes the job opening creation successfully
  And a success message is displayed confirming the job opening has been created

  Examples:
    | job_title          | job_description                                                                                          |
    | Software Engineer   | Develop and maintain software applications, ensuring high performance and responsiveness.                |

  @valid-job-opening
  Scenario Outline: Open Create New Job Opening Form
    Given the user fills in the Job Title field with a valid title
    And the user fills in the Job Description field with a valid description
    And the user fills in optional fields with valid data
      | Field         | Value                        |
      | Work Location | "<work_location>"           |
      | Job Type      | "<job_type>"                |
    When the user clicks the Save button
    Then the system processes the job opening creation successfully
    And a success message is displayed confirming the job opening has been created

    Examples:
      | work_location | job_type   |
      | Remote        | Full-time  |

  @mandatory_fields_empty
  Scenario Outline: Open Create New Job Opening Form
    Given the user leaves the Job Title field empty
    And the user fills in the Job Description field with "<job_description>"
    When the user clicks on the Save button
    Then an error message is displayed indicating that the Job Title is required
    And the Create New Job Opening form remains open for correction

    Examples:
      | job_description                                                      |
      | A valid job description that provides details about the responsibilities and requirements of the position. |

  @invalid-job-title
  Scenario Outline: Open Create New Job Opening Form
    When I enter "<job_title>"
    And I click the Save button
    Then an error message is displayed indicating that the Job Title exceeds the character limit
    And the Create New Job Opening form remains open for correction

    Examples:
      | job_title                                                                                                                                      |
      | aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa |

  @invalid-job_description
  Scenario Outline: Open Create New Job Opening Form
    When I enter "<job_description>"
    And I click the Save button
    Then an error message is displayed indicating that the Job Description exceeds the character limit
    And the Create New Job Opening form remains open for correction

    Examples:
      | job_description                                                                                                                                                                                                 |
      | aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa |

  @duplicate_title_error
  Scenario Outline: Open Create New Job Opening Form
    When I fill in the Job Title field with "<job_title>"
    And I fill in the Job Description field with "<job_description>"
    And I click on the Save button
    Then an error message is displayed indicating that the Job Title already exists
    And the Create New Job Opening form remains open for correction

    Examples:
      | job_title             | job_description                                 |
      | Existing Job Title    | This is a valid job description for the position. |

@invalid-job-title
Scenario Outline: Open Create New Job Opening Form
  When I enter "<job_title>"
  And I click the Save button
  Then an error message should be displayed indicating that the Job Title contains invalid characters
  And the Create New Job Opening form remains open for correction

  Examples:
    | job_title         |
    | Job Title!@#$$%   |

@invalid-salary-input
Scenario Outline: Open Create New Job Opening Form
  Given I fill in the Job Title field with "<job_title>"
  And I fill in the Job Description field with "<job_description>"
  And I enter invalid data in the Salary field as "<salary>"
  When I click on the Save button
  Then an error message should be displayed indicating that the Salary field contains invalid data
  And the Create New Job Opening form remains open for correction

  Examples:
    | job_title          | job_description                                                         | salary   |
    | Software Engineer   | Develop and maintain software applications, ensuring high performance and responsiveness. | -50000   |

  @error-message-display
  Scenario Outline: Open Create New Job Opening Form
    When the user leaves all fields empty
    And the user clicks the Save button
    Then an error message is displayed indicating that all mandatory fields must be filled
    And the Create New Job Opening form remains open for correction

    Examples:
      |   |
      |   |

  @open_job_opening_form
  Scenario Outline: Open Create New Job Opening Form
    When the user clicks on the Add Job Opening button
    Then the Create New Job Opening form opens successfully
    And the user closes the form
    When the user clicks on the Add Job Opening button again
    Then the Create New Job Opening form opens successfully
    And the form is reset to its initial state upon each opening

    Examples:
      |   |
      |   |

@max-character-limits
Scenario Outline: Open Create New Job Opening Form
  Given the user enters the maximum allowed characters in the Job Title field
  And the user enters the maximum allowed characters in the Job Description field
  And the user enters the maximum allowed characters in the Job Requirements field
  When the user clicks on the Save button
  Then the system processes the job opening creation successfully
  And a success message is displayed confirming the job opening has been created

  Examples:
    | Job Title                       | Job Description                  | Job Requirements               |
    | aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa |
    | aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa |
    | aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa |

  @valid-job-opening
  Scenario Outline: Open Create New Job Opening Form
    Given the user fills in the Job Title field with "<job_title>"
    And the user fills in the Job Description field with "<job_description>"
    And the user enters special characters in the optional Benefits field as "<benefits>"
    When the user clicks the Save button
    Then the system processes the job opening creation successfully
    And a success message is displayed confirming the job opening has been created

    Examples:
      | job_title                        | job_description                                                                                      | benefits                                    |
      | Software Engineer @ XYZ Corp!    | We are looking for a Software Engineer with experience in Java, Python, and cloud technologies. Benefits include health insurance, 401(k), and flexible working hours. | Health insurance, 401(k), flexible working hours! |

  @min-character-limits
  Scenario Outline: Enter minimum character limits for job opening fields
    Given the user enters "<job_title>" in the Job Title field
    And the user enters "<job_description>" in the Job Description field
    And the user enters "<job_requirements>" in the Job Requirements field
    When the user clicks on the Save button
    Then the system processes the job opening creation successfully
    And a success message is displayed confirming the job opening has been created

    Examples:
      | job_title | job_description | job_requirements |
      | a         | a               | a                |
