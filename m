From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mkdocs: move to python3Packages.mkdocs
Date: Sun, 23 Jan 2022 17:39:09 +0000
Message-ID: <156347.patch.d6521c5ef7ef@nixpkgs.nixlore.dev>
In-Reply-To: <156347@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347/commits/d6521c5ef7efbdb01f35b5e60b7f2a2625bc7b06
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs/default.nix         | 67 +++++++++++++++++++
 .../tools/documentation/mkdocs/default.nix    | 67 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 70 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/development/python-modules/mkdocs/default.nix
 delete mode 100644 pkgs/development/tools/documentation/mkdocs/default.nix

diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
new file mode 100644
index 000000000000..f7774cc7127e
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+with python3.pkgs;
+
+buildPythonApplication rec {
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
index 87a04b56c607..c8e6e7060ba6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15103,7 +15103,7 @@ with pkgs;
 
   mkcert = callPackage ../development/tools/misc/mkcert { };
 
-  mkdocs = callPackage ../development/tools/documentation/mkdocs { };
+  mkdocs = with python3Packages; toPythonApplication mkdocs;
 
   mmtf-cpp = callPackage ../development/libraries/science/chemistry/mmtf-cpp { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c9f6fc733f3..90ff72621b4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5037,6 +5037,8 @@ in {
 
   mizani = callPackage ../development/python-modules/mizani { };
 
+  mkdocs = callPackage ../development/python-modules/mkdocs { };
+
   mkl-service = callPackage ../development/python-modules/mkl-service { };
 
   ml-collections = callPackage ../development/python-modules/ml-collections { };
