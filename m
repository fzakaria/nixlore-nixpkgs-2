From: "nviets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.shinywidgets: init at 0.2.0
Date: Wed, 10 May 2023 23:39:01 +0000
Message-ID: <231189.patch.cf2dc85a3ae8@nixpkgs.nixlore.dev>
In-Reply-To: <231189@nixpkgs.nixlore.dev>
References: <231189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231189/commits/cf2dc85a3ae881ae058a7ee7172099499f4175bb
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rsconnect-python/default.nix              | 11 ++--
 .../python-modules/shiny/default.nix          |  6 +-
 .../python-modules/shinywidgets/default.nix   | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 67 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/python-modules/shinywidgets/default.nix

diff --git a/pkgs/development/python-modules/rsconnect-python/default.nix b/pkgs/development/python-modules/rsconnect-python/default.nix
index fcd165d9c854..b973b20c2871 100644
--- a/pkgs/development/python-modules/rsconnect-python/default.nix
+++ b/pkgs/development/python-modules/rsconnect-python/default.nix
@@ -6,7 +6,7 @@
 
 # setup requirements
 , setuptools
-, setuptools_scm
+, setuptools-scm
 , toml
 , wheel
 
@@ -26,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "rsconnect-python";
-  version = "1.16.0";
+  version = "1.18.0";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "rstudio";
     repo = "rsconnect-python";
     rev = "${version}";
-    hash = "sha256-DWfr2baGfAp6CdDS/cCinG12XBGoViwEFkxW8zPT86Q=";
+    hash = "sha256-87S5Kt+LhojhUOGMep8VVZcwh1GhY5DWnixp2idycto=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -45,7 +45,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     setuptools
-    setuptools_scm
+    setuptools-scm
     toml
     wheel
   ];
@@ -65,11 +65,12 @@ buildPythonPackage rec {
     ipykernel
   ];
 
+  # skip test that tries to use conda
   checkPhase = ''
     runHook preCheck
     # Needed to avoid /homeless-shelter error
     export HOME=$(mktemp -d)
-    pytest tests/
+    pytest tests/ -k "not test_conda_env_export"
     runHook postCheck
   '';
 
diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index 3336396c9881..e41de5f871a2 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -10,6 +10,7 @@
 , uvicorn
 , starlette
 , contextvars
+, watchfiles
 , websockets
 , python-multipart
 , htmltools
@@ -36,7 +37,7 @@
 
 buildPythonPackage rec {
   pname = "shiny";
-  version = "0.3.3";
+  version = "0.4.0";
   format = "setuptools";
   disabled = pythonOlder "3.7";
 
@@ -44,7 +45,7 @@ buildPythonPackage rec {
     owner = "rstudio";
     repo = "py-shiny";
     rev = "v${version}";
-    hash = "sha256-xaLVaiVKzCTGzTdRDRCkmCr+ZebYl4OdRihsTh+cd88=";
+    hash = "sha256-u53/Pb6Z2Gg3WRpi8I2i6lfQPnya8z7savE26/n7tHY=";
   };
 
   nativeBuildInputs = [
@@ -56,6 +57,7 @@ buildPythonPackage rec {
     uvicorn
     starlette
     contextvars
+    watchfiles
     websockets
     python-multipart
     htmltools
diff --git a/pkgs/development/python-modules/shinywidgets/default.nix b/pkgs/development/python-modules/shinywidgets/default.nix
new file mode 100644
index 000000000000..a46a8a1a471e
--- /dev/null
+++ b/pkgs/development/python-modules/shinywidgets/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+
+# setup requires
+, setuptools
+
+# install requires
+, ipywidgets
+, jupyter-core
+, shiny
+, python-dateutil
+, importlib-metadata
+}:
+
+buildPythonPackage rec {
+  pname = "shinywidgets";
+  version = "0.2.0";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rstudio";
+    repo = "py-shinywidgets";
+    rev = "v${version}";
+    hash = "sha256-D7Xdho74IIOR0b2v5ScRZoevhnBeWExDxwu40XjnSuc=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    ipywidgets
+    jupyter-core
+    shiny
+    python-dateutil
+    importlib-metadata
+  ];
+
+  # no unit tests as of 0.2.0
+  doCheck = false;
+
+  pythonImportsCheck = [ "shinywidgets" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/rstudio/py-shinywidgets";
+    description = "Render ipywidgets inside a Shiny app.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nviets ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef001a194b47..b19a709e91d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11194,6 +11194,8 @@ self: super: with self; {
 
   shiny = callPackage ../development/python-modules/shiny { };
 
+  shinywidgets = callPackage ../development/python-modules/shinywidgets { };
+
   shippai = callPackage ../development/python-modules/shippai { };
 
   shiv = callPackage ../development/python-modules/shiv { };
