From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.conda-package-handling: init at 2.2.0
Date: Tue, 18 Apr 2023 20:57:23 +0000
Message-ID: <226930.patch.27979cba4212@nixpkgs.nixlore.dev>
In-Reply-To: <226930@nixpkgs.nixlore.dev>
References: <226930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226930/commits/27979cba4212d46431bc90c992c3ad10e9e7280d
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../conda-package-handling/default.nix        | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/conda-package-handling/default.nix

diff --git a/pkgs/development/python-modules/conda-package-handling/default.nix b/pkgs/development/python-modules/conda-package-handling/default.nix
new file mode 100644
index 000000000000..8014a43cd929
--- /dev/null
+++ b/pkgs/development/python-modules/conda-package-handling/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, conda-package-streaming
+, pythonOlder
+, pytestCheckHook
+, pytest-cov
+, pytest-mock
+}:
+
+buildPythonPackage rec {
+
+  pname = "conda-package-handling";
+  version = "2.2.0";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "conda";
+    repo = pname;
+    rev = version;
+    hash = "sha256-WeGfmT6lLwcwhheLBPMFcVMudY+zPsvTuXuOsiEAorQ=";
+  };
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-cov
+    pytest-mock
+  ];
+
+  propagatedBuildInputs = [
+    conda-package-streaming
+  ];
+
+  pythonImportsCheck = [ "conda_package_handling" ];
+
+  meta = with lib; {
+    description = "Create and extract conda packages of various formats";
+    homepage = "https://github.com/conda/conda-package-handling";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ r-burns ];
+    mainProgram = "cph";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47113579c9e0..05cde8231b9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6463,6 +6463,8 @@ with pkgs;
 
   conda = callPackage ../tools/package-management/conda { };
 
+  conda-package-handling = with python3Packages; toPythonApplication conda-package-handling;
+
   conduktor = callPackage ../applications/misc/conduktor { };
 
   console-bridge = callPackage ../development/libraries/console-bridge { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6af7bc477edc..ea179dabcc8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1997,6 +1997,8 @@ self: super: with self; {
 
   conda = callPackage ../development/python-modules/conda { };
 
+  conda-package-handling = callPackage ../development/python-modules/conda-package-handling { };
+
   conda-package-streaming = callPackage ../development/python-modules/conda-package-streaming { };
 
   confection = callPackage ../development/python-modules/confection { };
