From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] autoflake: move to pythonPackages
Date: Mon, 09 Jan 2023 16:35:17 +0000
Message-ID: <209900.patch.2b671e96a88f@nixpkgs.nixlore.dev>
In-Reply-To: <209900@nixpkgs.nixlore.dev>
References: <209900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209900/commits/2b671e96a88ff40c0a519a0ae24c66c61f0d36e1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is imported by pydantic.
---
 .../python-modules/autoflake/default.nix      | 40 +++++++++++++++++++
 .../tools/analysis/autoflake/default.nix      | 37 -----------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 43 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/development/python-modules/autoflake/default.nix
 delete mode 100644 pkgs/development/tools/analysis/autoflake/default.nix

diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
new file mode 100644
index 000000000000..2eebefa5c11d
--- /dev/null
+++ b/pkgs/development/python-modules/autoflake/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyflakes
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "autoflake";
+  version = "1.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-YaNTASz/arlMoGKCPR+y9pLErNpRx2/4Oo13kV+6Ueo=";
+  };
+
+  propagatedBuildInputs = [
+    pyflakes
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "autoflake"
+  ];
+
+  disabledTests = [
+    # AssertionError: True is not false
+    "test_is_literal_or_name"
+  ];
+
+  meta = with lib; {
+    description = "Tool to remove unused imports and unused variables";
+    homepage = "https://github.com/myint/autoflake";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yuriaisaka ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/autoflake/default.nix b/pkgs/development/tools/analysis/autoflake/default.nix
deleted file mode 100644
index adc861588dd5..000000000000
--- a/pkgs/development/tools/analysis/autoflake/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "autoflake";
-  version = "1.4";
-
-  src = python3.pkgs.fetchPypi {
-    inherit pname version;
-    hash = "sha256-YaNTASz/arlMoGKCPR+y9pLErNpRx2/4Oo13kV+6Ueo=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    pyflakes
-  ];
-
-  checkInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "autoflake"
-  ];
-
-  disabledTests = [
-    # AssertionError: True is not false
-    "test_is_literal_or_name"
-  ];
-
-  meta = with lib; {
-    description = "Tool to remove unused imports and unused variables";
-    homepage = "https://github.com/myint/autoflake";
-    license = licenses.mit;
-    maintainers = with maintainers; [ yuriaisaka ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0aabf7a24d2..89f95690f485 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2644,7 +2644,7 @@ with pkgs;
 
   authenticator = callPackage ../applications/misc/authenticator { };
 
-  autoflake = callPackage ../development/tools/analysis/autoflake { };
+  autoflake = with python3.pkgs; toPythonApplication autoflake;
 
   autospotting = callPackage ../applications/misc/autospotting { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22b9f25bc400..4b89b98c0dc2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -780,6 +780,8 @@ self: super: with self; {
 
   autofaiss = callPackage ../development/python-modules/autofaiss { };
 
+  autoflake = callPackage ../development/python-modules/autoflake { };
+
   autograd = callPackage ../development/python-modules/autograd { };
 
   autoit-ripper = callPackage ../development/python-modules/autoit-ripper { };
