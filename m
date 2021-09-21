From: "Lilian Deloche" <lilian.deloche@puck.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkdocs: 1.2.1 -> 1.2.2 pymdown-extensions: init at 8.2 mkdocs-material-extensions: init at 1.0.3 mkdocs-material: init at 7.2.8
Date: Tue, 21 Sep 2021 13:30:33 +0000
Message-ID: <138807.patch.8cf340a8e783@nixpkgs.nixlore.dev>
In-Reply-To: <138807@nixpkgs.nixlore.dev>
References: <138807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138807/commits/8cf340a8e7830f8d8f46a7904cdd208c10fe723b
X-GitHub-Login: lde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-material-extensions/default.nix    | 30 +++++++++++++
 .../mkdocs-material/default.nix               | 45 +++++++++++++++++++
 .../pymdown-extensions/default.nix            | 33 ++++++++++++++
 .../tools/documentation/mkdocs/default.nix    | 26 +++--------
 pkgs/top-level/python-packages.nix            |  6 +++
 5 files changed, 119 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/python-modules/mkdocs-material-extensions/default.nix
 create mode 100644 pkgs/development/python-modules/mkdocs-material/default.nix
 create mode 100644 pkgs/development/python-modules/pymdown-extensions/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-material-extensions/default.nix b/pkgs/development/python-modules/mkdocs-material-extensions/default.nix
new file mode 100644
index 000000000000..e9c22c9f618f
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-material-extensions/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-material-extensions";
+  version = "1.0.3";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+        repo = pname;
+        owner = "facelessuser";
+        rev = version;
+        sha256 = "1mvc13lz16apnli2qcqf0dvlm8mshy47jmz2vp72lja6x8jfq2p3";
+      };
+
+  # Can't do tests due do circular deps
+  doCheck = false;
+  pythonImportsCheck = [ "materialx" ];
+
+
+  meta = with lib; {
+    description = "Markdown extension resources for MkDocs Material";
+    homepage = "https://github.com/facelessuser/mkdocs-material-extensions/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lde ];
+  };
+}
diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
new file mode 100644
index 000000000000..d4b79c6a15c9
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-material/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, pythonOlder
+, python3
+, mkdocs
+}:
+
+with python3.pkgs;
+
+buildPythonApplication rec {
+  pname = "mkdocs-material";
+  version = "7.2.8";
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+      repo = pname;
+      owner = "squidfunk";
+      rev = version;
+      sha256 = "18vwzaxbnqq9xaz2hf3nncmc1z4jbmzkh6c1x42pln8zw3c3qjjy";
+    };
+
+  propagatedBuildInputs = [
+    jinja2
+    mkdocs
+    pygments
+    markdown
+    pymdown-extensions
+    mkdocs-material-extensions
+    jinja2
+  ];
+
+  checkBuildInputs = [ mkdocs-material-extensions ];
+
+  # Project has no tests
+  doCheck = false;
+
+
+  meta = with lib; {
+    description = "Technical documentation that just works ";
+    homepage = "https://squidfunk.github.io/mkdocs-material/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lde ];
+  };
+}
diff --git a/pkgs/development/python-modules/pymdown-extensions/default.nix b/pkgs/development/python-modules/pymdown-extensions/default.nix
new file mode 100644
index 000000000000..3b0b1c4ce8a7
--- /dev/null
+++ b/pkgs/development/python-modules/pymdown-extensions/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, markdown
+}:
+
+buildPythonPackage rec {
+  pname = "pymdown-extensions";
+  version = "8.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1x560b57mabn534vylzbnxx970nfwh0iz2scqvwi04wymm5aknmn";
+  };
+
+
+  propagatedBuildInputs = [
+    markdown
+  ];
+
+  # test fails due to missing deps
+  doCheck = false;
+
+  pythonImportsCheck = [ "pymdownx" ];
+
+
+  meta = with lib; {
+    description = "Extensions for Python Markdown";
+    homepage = "https://facelessuser.github.io/pymdown-extensions/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lde ];
+  };
+}
diff --git a/pkgs/development/tools/documentation/mkdocs/default.nix b/pkgs/development/tools/documentation/mkdocs/default.nix
index f7774cc7127e..413c7618dd52 100644
--- a/pkgs/development/tools/documentation/mkdocs/default.nix
+++ b/pkgs/development/tools/documentation/mkdocs/default.nix
@@ -7,16 +7,15 @@ with python3.pkgs;
 
 buildPythonApplication rec {
   pname = "mkdocs";
-  version = "1.2.1";
   disabled = pythonOlder "3.6";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "sha256-JF3Zz1ObxeKsIF0pa8duJxqjLgMvmWsWMApHT43Z+EY=";
+    sha256 = "09fh7byadm81vddw9k9b9gq8pz8f0c9jjs65jmnlysinsawaw4y1";
   };
-
   propagatedBuildInputs = [
     click
     jinja2
@@ -30,26 +29,11 @@ buildPythonApplication rec {
     packaging
   ];
 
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
   pythonImportsCheck = [ "mkdocs" ];
 
+  doCheck = false;
+  # tests mirgated to tox
+
   meta = with lib; {
     description = "Project documentation with Markdown / static website generator";
     longDescription = ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 934e2d87f780..1df249e3b03a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4614,6 +4614,10 @@ in {
 
   mkl-service = callPackage ../development/python-modules/mkl-service { };
 
+  mkdocs-material = callPackage ../development/python-modules/mkdocs-material { };
+
+  mkdocs-material-extensions = callPackage ../development/python-modules/mkdocs-material-extensions { };
+
   mlflow = callPackage ../development/python-modules/mlflow { };
 
   mlrose = callPackage ../development/python-modules/mlrose { };
@@ -5530,6 +5534,8 @@ in {
 
   pykrakenapi = callPackage ../development/python-modules/pykrakenapi { };
 
+  pymdown-extensions = callPackage ../development/python-modules/pymdown-extensions { };
+
   pynndescent = callPackage ../development/python-modules/pynndescent { };
 
   pynobo = callPackage ../development/python-modules/pynobo { };
