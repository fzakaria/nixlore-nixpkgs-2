From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkdocs: use toPythonApplication
Date: Fri, 27 Aug 2021 11:04:25 +0000
Message-ID: <135895.patch.723ab51f79ce@nixpkgs.nixlore.dev>
In-Reply-To: <135895@nixpkgs.nixlore.dev>
References: <135895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135895/commits/723ab51f79cea62d9e38ab399cb2ea7033d6dca3
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs/default.nix         | 77 +++++++++++++++++++
 .../tools/documentation/mkdocs/default.nix    | 67 ----------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 80 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/development/python-modules/mkdocs/default.nix
 delete mode 100644 pkgs/development/tools/documentation/mkdocs/default.nix

diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
new file mode 100644
index 000000000000..a8b8a9821998
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -0,0 +1,77 @@
+{ lib, buildPythonPackage, fetchFromGitHub
+, pythonOlder
+, Babel
+, mock
+, pytestCheckHook
+, click
+, ghp-import
+, importlib-metadata
+, jinja2
+, markdown
+, mergedeep
+, packaging
+, pyyaml
+, pyyaml-env-tag
+, watchdog
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs";
+  version = "1.2.1";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-JF3Zz1ObxeKsIF0pa8duJxqjLgMvmWsWMApHT43Z+EY=";
+  };
+
+  propagatedBuildInputs = [
+    click
+    jinja2
+    markdown
+    mergedeep
+    pyyaml
+    pyyaml-env-tag
+    ghp-import
+    importlib-metadata
+    watchdog
+    packaging
+  ];
+
+  checkInputs = [
+    Babel
+    mock
+    pytestCheckHook
+  ];
+
+  postPatch = ''
+    # Remove test due to missing requirement
+    rm mkdocs/tests/theme_tests.py
+  '';
+
+  pytestFlagsArray = [ "mkdocs/tests/*.py" ];
+
+  disabledTests = [
+    # Don't start a test server
+    "testing_server"
+  ];
+
+  pythonImportsCheck = [ "mkdocs" ];
+
+  meta = with lib; {
+    description = "Project documentation with Markdown / static website generator";
+    longDescription = ''
+      MkDocs is a fast, simple and downright gorgeous static site generator that's
+      geared towards building project documentation. Documentation source files
+      are written in Markdown, and configured with a single YAML configuration file.
+
+      MkDocs can also be used to generate general-purpose websites.
+    '';
+    homepage = "http://mkdocs.org/";
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ rkoe ];
+  };
+}
diff --git a/pkgs/development/tools/documentation/mkdocs/default.nix b/pkgs/development/tools/documentation/mkdocs/default.nix
deleted file mode 100644
index f7774cc7127e..000000000000
--- a/pkgs/development/tools/documentation/mkdocs/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib
-, python3
-, fetchFromGitHub
-}:
-
-with python3.pkgs;
-
-buildPythonApplication rec {
-  pname = "mkdocs";
-  version = "1.2.1";
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-JF3Zz1ObxeKsIF0pa8duJxqjLgMvmWsWMApHT43Z+EY=";
-  };
-
-  propagatedBuildInputs = [
-    click
-    jinja2
-    markdown
-    mergedeep
-    pyyaml
-    pyyaml-env-tag
-    ghp-import
-    importlib-metadata
-    watchdog
-    packaging
-  ];
-
-  checkInputs = [
-    Babel
-    mock
-    pytestCheckHook
-  ];
-
-  postPatch = ''
-    # Remove test due to missing requirement
-    rm mkdocs/tests/theme_tests.py
-  '';
-
-  pytestFlagsArray = [ "mkdocs/tests/*.py" ];
-
-  disabledTests = [
-    # Don't start a test server
-    "testing_server"
-  ];
-
-  pythonImportsCheck = [ "mkdocs" ];
-
-  meta = with lib; {
-    description = "Project documentation with Markdown / static website generator";
-    longDescription = ''
-      MkDocs is a fast, simple and downright gorgeous static site generator that's
-      geared towards building project documentation. Documentation source files
-      are written in Markdown, and configured with a single YAML configuration file.
-
-      MkDocs can also be used to generate general-purpose websites.
-    '';
-    homepage = "http://mkdocs.org/";
-    license = licenses.bsd2;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ rkoe ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3597b93ea47d..4bbf085b6ae3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14164,7 +14164,7 @@ with pkgs;
 
   mkcert = callPackage ../development/tools/misc/mkcert { };
 
-  mkdocs = callPackage ../development/tools/documentation/mkdocs { };
+  mkdocs = with python3Packages; toPythonApplication mkdocs;
 
   mmtf-cpp = callPackage ../development/libraries/science/chemistry/mmtf-cpp { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ef3b52af0a4..08d9deb51808 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4562,6 +4562,8 @@ in {
 
   mixpanel = callPackage ../development/python-modules/mixpanel { };
 
+  mkdocs = callPackage ../development/python-modules/mkdocs { };
+
   mkl-service = callPackage ../development/python-modules/mkl-service { };
 
   mlflow = callPackage ../development/python-modules/mlflow { };
