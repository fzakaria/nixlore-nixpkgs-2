From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.qtconsole: 5.2.2 -> 5.3.0
Date: Tue, 29 Mar 2022 03:40:09 +0000
Message-ID: <166180.patch.96b776d047bb@nixpkgs.nixlore.dev>
In-Reply-To: <166180@nixpkgs.nixlore.dev>
References: <166180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166180/commits/96b776d047bb45f8ea15b8f4f79d516a3f52bb09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtconsole/default.nix      | 33 ++++++++++++++-----
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/qtconsole/default.nix b/pkgs/development/python-modules/qtconsole/default.nix
index 4cf9bd022dab..d9a4e4492f19 100644
--- a/pkgs/development/python-modules/qtconsole/default.nix
+++ b/pkgs/development/python-modules/qtconsole/default.nix
@@ -1,9 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, nose
-, isPy27
-, mock
+, flaky
 , traitlets
 , jupyter_core
 , jupyter-client
@@ -11,26 +9,43 @@
 , ipykernel
 , pyqt5
 , qtpy
+, pythonOlder
+, pytest-qt
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "qtconsole";
-  version = "5.2.2";
+  version = "5.3.0";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "8f9db97b27782184efd0a0f2d57ea3bd852d053747a2e442a9011329c082976d";
+    sha256 = "sha256-jjUg/cdeRqvEzGz/7KFvomUnVBCbiug5+ijifR66ViU=";
   };
 
-  checkInputs = [ nose ] ++ lib.optionals isPy27 [mock];
-  propagatedBuildInputs = [traitlets jupyter_core jupyter-client pygments ipykernel pyqt5 qtpy];
+  propagatedBuildInputs = [
+    traitlets
+    jupyter_core
+    jupyter-client
+    pygments
+    ipykernel
+    pyqt5
+    qtpy
+  ];
 
-  # : cannot connect to X server
+  checkInputs = [
+    flaky
+    pytest-qt
+    pytestCheckHook
+  ];
+
+  # qtconsole/tests/test_00_console_widget.py Fatal Python error: Aborted
   doCheck = false;
 
   meta = {
     description = "Jupyter Qt console";
-    homepage = "https://jupyter.org/";
+    homepage = "https://github.com/jupyter/qtconsole";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ fridh ];
