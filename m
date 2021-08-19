From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.detect-secrets: transform to buildPythonPackage
Date: Thu, 19 Aug 2021 22:16:15 +0000
Message-ID: <134892.patch.6937234b62f2@nixpkgs.nixlore.dev>
In-Reply-To: <134892@nixpkgs.nixlore.dev>
References: <134892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134892/commits/6937234b62f2c659a98a4c95555a63cf9956b732
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/detect-secrets/default.nix | 75 +++++++++++++++++++
 .../tools/detect-secrets/default.nix          | 75 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 78 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/development/python-modules/detect-secrets/default.nix
 delete mode 100644 pkgs/development/tools/detect-secrets/default.nix

diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
new file mode 100644
index 000000000000..2e07f98d78dd
--- /dev/null
+++ b/pkgs/development/python-modules/detect-secrets/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, gibberish-detector
+, isPy27
+, mock
+, pyahocorasick
+, pytestCheckHook
+, pyyaml
+, requests
+, responses
+, unidiff
+}:
+
+buildPythonPackage rec {
+  pname = "detect-secrets";
+  version = "1.1.0";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "Yelp";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-dj0lqm9s8OKhM4OmNrmGVRc32/ZV0I9+5WcW2hvLwu0=";
+  };
+
+  propagatedBuildInputs = [
+    gibberish-detector
+    pyyaml
+    pyahocorasick
+    requests
+  ];
+
+  checkInputs = [
+    mock
+    pytestCheckHook
+    responses
+    unidiff
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d);
+  '';
+
+  disabledTests = [
+    # Tests are failing for various reasons. Needs to be adjusted with the next update
+    "test_baseline_filters_out_known_secrets"
+    "test_basic"
+    "test_does_not_modify_slim_baseline"
+    "test_handles_each_path_separately"
+    "test_handles_multiple_directories"
+    "test_load_and_output"
+    "test_make_decisions"
+    "test_modifies_baseline"
+    "test_no_files_in_git_repo"
+    "test_outputs_baseline_if_none_supplied"
+    "test_saves_to_baseline"
+    "test_scan_all_files"
+    "test_should_scan_all_files_in_directory_if_flag_is_provided"
+    "test_should_scan_specific_non_tracked_file"
+    "test_should_scan_tracked_files_in_directory"
+    "test_start_halfway"
+    "test_works_from_different_directory"
+    "TestModifiesBaselineFromVersionChange"
+  ];
+
+  pythonImportsCheck = [ "detect_secrets" ];
+
+  meta = with lib; {
+    description = "An enterprise friendly way of detecting and preventing secrets in code";
+    homepage = "https://github.com/Yelp/detect-secrets";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ marsam ];
+  };
+}
diff --git a/pkgs/development/tools/detect-secrets/default.nix b/pkgs/development/tools/detect-secrets/default.nix
deleted file mode 100644
index 5dc765ffe6f3..000000000000
--- a/pkgs/development/tools/detect-secrets/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ lib
-, buildPythonApplication
-, fetchFromGitHub
-, gibberish-detector
-, isPy27
-, mock
-, pyahocorasick
-, pytestCheckHook
-, pyyaml
-, requests
-, responses
-, unidiff
-}:
-
-buildPythonApplication rec {
-  pname = "detect-secrets";
-  version = "1.1.0";
-  disabled = isPy27;
-
-  src = fetchFromGitHub {
-    owner = "Yelp";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-dj0lqm9s8OKhM4OmNrmGVRc32/ZV0I9+5WcW2hvLwu0=";
-  };
-
-  propagatedBuildInputs = [
-    gibberish-detector
-    pyyaml
-    pyahocorasick
-    requests
-  ];
-
-  checkInputs = [
-    mock
-    pytestCheckHook
-    responses
-    unidiff
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
-  disabledTests = [
-    # Tests are failing for various reasons. Needs to be adjusted with the next update
-    "test_baseline_filters_out_known_secrets"
-    "test_basic"
-    "test_does_not_modify_slim_baseline"
-    "test_handles_each_path_separately"
-    "test_handles_multiple_directories"
-    "test_load_and_output"
-    "test_make_decisions"
-    "test_modifies_baseline"
-    "test_no_files_in_git_repo"
-    "test_outputs_baseline_if_none_supplied"
-    "test_saves_to_baseline"
-    "test_scan_all_files"
-    "test_should_scan_all_files_in_directory_if_flag_is_provided"
-    "test_should_scan_specific_non_tracked_file"
-    "test_should_scan_tracked_files_in_directory"
-    "test_start_halfway"
-    "test_works_from_different_directory"
-    "TestModifiesBaselineFromVersionChange"
-  ];
-
-  pythonImportsCheck = [ "detect_secrets" ];
-
-  meta = with lib; {
-    description = "An enterprise friendly way of detecting and preventing secrets in code";
-    homepage = "https://github.com/Yelp/detect-secrets";
-    license = licenses.asl20;
-    maintainers = [ maintainers.marsam ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 018254044303..3f89a6090b97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1476,7 +1476,7 @@ with pkgs;
 
   deskew = callPackage ../applications/graphics/deskew { };
 
-  detect-secrets = python3Packages.callPackage ../development/tools/detect-secrets { };
+  detect-secrets = with python3Packages; toPythonApplication detect-secrets;
 
   dfmt = callPackage ../tools/text/dfmt { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38a487cfcc3f..f39055bbedc6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1930,6 +1930,8 @@ in {
 
   desktop-notifier = callPackage ../development/python-modules/desktop-notifier { };
 
+  detect-secrets= callPackage ../development/python-modules/detect-secrets { };
+
   devolo-home-control-api = callPackage ../development/python-modules/devolo-home-control-api { };
 
   devpi-common = callPackage ../development/python-modules/devpi-common { };
