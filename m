From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github: use issue forms for templates
Date: Mon, 02 May 2022 14:07:52 +0000
Message-ID: <171258.patch.70f3d65f24ae@nixpkgs.nixlore.dev>
In-Reply-To: <171258@nixpkgs.nixlore.dev>
References: <171258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171258/commits/70f3d65f24aea39a1ab74f07a707c0ae18b3f5fb
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE.md                     | 11 ----
 .github/ISSUE_TEMPLATE/bug_report.md          | 40 -------------
 .github/ISSUE_TEMPLATE/bug_report.yml         | 59 +++++++++++++++++++
 .../out_of_date_package_report.md             | 48 ---------------
 .../out_of_date_package_report.yml            | 53 +++++++++++++++++
 .github/ISSUE_TEMPLATE/packaging_request.md   | 18 ------
 .github/ISSUE_TEMPLATE/packaging_request.yml  | 52 ++++++++++++++++
 7 files changed, 164 insertions(+), 117 deletions(-)
 delete mode 100644 .github/ISSUE_TEMPLATE.md
 delete mode 100644 .github/ISSUE_TEMPLATE/bug_report.md
 create mode 100644 .github/ISSUE_TEMPLATE/bug_report.yml
 delete mode 100644 .github/ISSUE_TEMPLATE/out_of_date_package_report.md
 create mode 100644 .github/ISSUE_TEMPLATE/out_of_date_package_report.yml
 delete mode 100644 .github/ISSUE_TEMPLATE/packaging_request.md
 create mode 100644 .github/ISSUE_TEMPLATE/packaging_request.yml

diff --git a/.github/ISSUE_TEMPLATE.md b/.github/ISSUE_TEMPLATE.md
deleted file mode 100644
index 1913e321a8c8..000000000000
--- a/.github/ISSUE_TEMPLATE.md
+++ /dev/null
@@ -1,11 +0,0 @@
-## Issue description
-
-
-
-### Steps to reproduce
-
-
-
-## Technical details
-
-Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
diff --git a/.github/ISSUE_TEMPLATE/bug_report.md b/.github/ISSUE_TEMPLATE/bug_report.md
deleted file mode 100644
index c197f0340239..000000000000
--- a/.github/ISSUE_TEMPLATE/bug_report.md
+++ /dev/null
@@ -1,40 +0,0 @@
----
-name: Bug report
-about: Create a report to help us improve
-title: ''
-labels: '0.kind: bug'
-assignees: ''
-
----
-
-### Describe the bug
-A clear and concise description of what the bug is.
-
-### Steps To Reproduce
-Steps to reproduce the behavior:
-1. ...
-2. ...
-3. ...
-
-### Expected behavior
-A clear and concise description of what you expected to happen.
-
-### Screenshots
-If applicable, add screenshots to help explain your problem.
-
-### Additional context
-Add any other context about the problem here.
-
-### Notify maintainers
-<!--
-Please @ people who are in the `meta.maintainers` list of the offending package or module.
-If in doubt, check `git blame` for whoever last touched something.
--->
-
-### Metadata
-Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
-
-```console
-[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
-output here
-```
diff --git a/.github/ISSUE_TEMPLATE/bug_report.yml b/.github/ISSUE_TEMPLATE/bug_report.yml
new file mode 100644
index 000000000000..a729539066ff
--- /dev/null
+++ b/.github/ISSUE_TEMPLATE/bug_report.yml
@@ -0,0 +1,59 @@
+name: Bug report
+description: Something isn't working correctly.
+labels: '0.kind: bug'
+
+body:
+  - type: textarea
+    attributes:
+      label: Describe the bug
+      description: A clear and concise description of what the bug is.
+    validations:
+      required: true
+
+  - type: textarea
+    attributes:
+      label: Steps to reproduce
+      description: Steps to reproduce the bug.
+      placeholder: |
+        1. ...
+        2. ...
+        3. ...
+    validations:
+      required: false
+
+  - type: textarea
+    attributes:
+      label: Expected behavior
+      description: A clear and concise description of what you expected to happen.
+    validations:
+      required: false
+
+  - type: textarea
+    attributes:
+      label: Screenshots
+      description: If applicable, add screenshots to help explain your problem.
+    validations:
+      required: false
+
+  - type: textarea
+    attributes:
+      label: Additional context
+      description: Add any other context about the problem here.
+    validations:
+      required: false
+
+  - type: textarea
+    attributes:
+      label: Metadata
+      description: Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result here.
+    validations:
+      required: true
+
+  - type: input
+    attributes:
+      label: Notify maintainers
+      description: |
+        Please @ people who are in the `meta.maintainers` list of the offending package or module.
+        If in doubt, check `git blame` for whoever last touched something.
+    validations:
+      required: true
diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
deleted file mode 100644
index f1535526c2a7..000000000000
--- a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
+++ /dev/null
@@ -1,48 +0,0 @@
----
-name: Out-of-date package reports
-about: For packages that are out-of-date
-title: ''
-labels: '9.needs: package (update)'
-assignees: ''
-
----
-
-
-###### Checklist
-
-<!-- Note that these are hard requirements -->
-
-<!--
-You can use the "Go to file" functionality on GitHub to find the package
-Then you can go to the history for this package
-Find the latest "package_name: old_version -> new_version" commit
-The "new_version" is the current version of the package
--->
-- [ ] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
-<!--
-Type the name of your package and try to find an open pull request for the package
-If you find an open pull request, you can review it!
-There's a high chance that you'll have the new version right away while helping the community!
--->
-- [ ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)
-
-###### Project name
-`nix search` name:
-<!--
-The current version can be found easily with the same process as above for checking the master branch
-If an open PR is present for the package, take this version as the current one and link to the PR
--->
-current version:
-desired version:
-
-###### Notify maintainers
-<!--
-Search your package here: https://search.nixos.org/packages?channel=unstable
-If no maintainer is listed for your package, tag the person that last updated the package
--->
-
-maintainers:
-
-###### Note for maintainers
-
-Please tag this issue in your PR.
diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.yml b/.github/ISSUE_TEMPLATE/out_of_date_package_report.yml
new file mode 100644
index 000000000000..a8831dab1df9
--- /dev/null
+++ b/.github/ISSUE_TEMPLATE/out_of_date_package_report.yml
@@ -0,0 +1,53 @@
+name: Out-of-date package report
+description: A package has not been updated to the latest version.
+labels: '9.needs: package (update)'
+
+body:
+  - type: input
+    attributes:
+      label: Package name
+      description: Name of the package which is out-of-date.
+    validations:
+      required: true
+
+  - type: input
+    attributes:
+      label: Current version
+      description: |
+        Check the [master branch](https://github.com/NixOS/nixpkgs) to find the current version.
+        1. Use the "Go to file" functionality on GitHub to find the package.
+        2. Then, go to the history for this package.
+        3. Find the latest "package_name: old_version -> new_version" commit.
+        4. The "new_version" is the current version of the package.
+      placeholder: X.Y.Z
+    validations:
+      required: true
+
+  - type: input
+    attributes:
+      label: Desired version
+      description: What version does the package need to be updated to?
+      placeholder: X.Y.Z
+    validations:
+      required: true
+
+  - type: checkboxes
+    attributes:
+      label: Existing pull requests
+      description: |
+        [Search for name of the package](https://github.com/NixOS/nixpkgs/pulls) and check if there is already a pull request to update it to the desired version.
+        If you find one, there is no need to create a new issue.
+
+        Please also consider reviewing the request! There's a high chance that you'll get the new version right away, while also helping the community!
+      options:
+        - label: I've checked that there are not any existing pull requests to update this package
+          required: true
+
+  - type: input
+    attributes:
+      label: Notify maintainers
+      description: |
+        Please @ people who are in the `meta.maintainers` list of the out-of-date package.
+        If in doubt, check `git blame` for whoever last touched something.
+    validations:
+      required: true
diff --git a/.github/ISSUE_TEMPLATE/packaging_request.md b/.github/ISSUE_TEMPLATE/packaging_request.md
deleted file mode 100644
index 1ddcd983f31b..000000000000
--- a/.github/ISSUE_TEMPLATE/packaging_request.md
+++ /dev/null
@@ -1,18 +0,0 @@
----
-name: Packaging requests
-about: For packages that are missing
-title: ''
-labels: '0.kind: packaging request'
-assignees: ''
-
----
-
-**Project description**
-_describe the project a little_
-
-**Metadata**
-
-* homepage URL:
-* source URL:
-* license: mit, bsd, gpl2+ , ...
-* platforms: unix, linux, darwin, ...
diff --git a/.github/ISSUE_TEMPLATE/packaging_request.yml b/.github/ISSUE_TEMPLATE/packaging_request.yml
new file mode 100644
index 000000000000..3828f51de09c
--- /dev/null
+++ b/.github/ISSUE_TEMPLATE/packaging_request.yml
@@ -0,0 +1,52 @@
+name: Packaging request
+description: A project is not yet available in Nixpkgs.
+labels: '0.kind: packaging request'
+
+body:
+  - type: input
+    attributes:
+      label: Project name
+      description: Name of the project which you would like to request a package for.
+    validations:
+      required: true
+
+  - type: textarea
+    attributes:
+      label: Project description
+      description: Provide a short description of the project.
+    validations:
+      required: true
+
+  - type: input
+    attributes:
+      label: Source URL
+      description: Where the source code of the project can be found.
+      placeholder: https://github.com/octocat/Hello-World/
+    validations:
+      required: true
+
+  - type: input
+    attributes:
+      label: Homepage URL
+      description: Homepage of the project. Can be its source repository if the project does not have a dedicated homepage.
+      placeholder: https://example.com/
+    validations:
+      required: true
+
+  - type: input
+    attributes:
+      label: License
+      description: License the project is released under.
+      placeholder: mit, bsd, gpl2+, ...
+    validations:
+      required: true
+
+  - type: checkboxes
+    attributes:
+      label: Platforms
+      description: Platforms supported by the project. Please tick at least one.
+      options:
+        - label: Linux
+        - label: Darwin
+    validations:
+      required: true
