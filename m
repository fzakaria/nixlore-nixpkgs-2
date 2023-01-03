From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] orange3: add tests for dependencies
Date: Tue, 03 Jan 2023 22:00:36 +0000
Message-ID: <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/75003dcb45a264d60059de4b8baffeaeb1b3929f
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anyqt: add some tests
orange-canvas-core: add some tests
orange-widget-base: add some tests
qasync: add some tests
---
 .../python-modules/anyqt/default.nix          | 22 +++++++++++++---
 .../orange-canvas-core/default.nix            | 25 +++++++++++++++++--
 .../orange-widget-base/default.nix            | 23 ++++++++++++++---
 .../python-modules/qasync/default.nix         | 15 +++++++++--
 4 files changed, 75 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
index 06fb0b6114ab..94170636200d 100644
--- a/pkgs/development/python-modules/anyqt/default.nix
+++ b/pkgs/development/python-modules/anyqt/default.nix
@@ -3,6 +3,7 @@
 , pythonOlder
 , fetchFromGitHub
 , pyqt5
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -18,11 +19,26 @@ buildPythonPackage rec {
     hash = "sha256-dL2EUAMzWKq/oN3rXiEC6emDJddmg4KclT5ONKA0jfk=";
   };
 
-  doCheck = false;
+  pythonImportsCheck = [ "AnyQt" ];
 
-  checkInputs = [ pyqt5 ];
+  doCheck = true;
 
-  pythonImportsCheck = [ "AnyQt" ];
+  checkInputs = [
+    pyqt5
+    pytestCheckHook
+  ];
+
+  # All of these fail because Qt modules cannot be imported
+  disabledTestPaths = [
+    "tests/test_qabstractitemview.py"
+    "tests/test_qaction_set_menu.py"
+    "tests/test_qactionevent_action.py"
+    "tests/test_qfontdatabase_static.py"
+    "tests/test_qpainter_draw_pixmap_fragments.py"
+    "tests/test_qsettings.py"
+    "tests/test_qstandarditem_insertrow.py"
+    "tests/test_qtest.py"
+  ];
 
   meta = with lib; {
     description = "A PyQt/PySide compatibility layer";
diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
index 943d1fe894aa..e0ddc9414b63 100644
--- a/pkgs/development/python-modules/orange-canvas-core/default.nix
+++ b/pkgs/development/python-modules/orange-canvas-core/default.nix
@@ -11,6 +11,7 @@
 , docutils
 , lockfile
 , qasync
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -41,10 +42,30 @@ buildPythonPackage rec {
     qasync
   ];
 
-  doCheck = false;
-
   pythonImportsCheck = [ "orangecanvas" ];
 
+  doCheck = true;
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+   # Other tests fail because Qt modules cannot be imported
+  pytestFlagsArray = [
+    "orangecanvas/registry/tests/test_base.py"
+    "orangecanvas/registry/tests/test_discovery.py"
+    "orangecanvas/scheme/tests/test_annotations.py"
+    "orangecanvas/scheme/tests/test_signalmanager.py"
+    "orangecanvas/utils/tests/test_after_exit.py"
+    "orangecanvas/utils/tests/test_graph.py"
+    "orangecanvas/utils/tests/test_markup.py"
+    "orangecanvas/utils/tests/test_qinvoke.py"
+    "orangecanvas/utils/tests/test_qobjref.py"
+    "orangecanvas/utils/tests/test_shtools.py"
+    "orangecanvas/utils/tests/test_utils.py"
+    "orangecanvas/canvas/items/tests/test_utils.py"
+  ];
+
   meta = with lib; {
     description = "A framework for building graphical user interfaces for editing workflows";
     longDescription = ''
diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
index 11528585b4fe..d7002cc243f8 100644
--- a/pkgs/development/python-modules/orange-widget-base/default.nix
+++ b/pkgs/development/python-modules/orange-widget-base/default.nix
@@ -1,15 +1,17 @@
 { lib
+, stdenv
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, pyqt-builder
 , setuptools
 , setuptools-scm
+, pyqt-builder
 , matplotlib
 , orange-canvas-core
 , pyqt5
 , pyqtgraph
 , typing-extensions
+, appnope
 }:
 
 buildPythonPackage rec {
@@ -25,21 +27,36 @@ buildPythonPackage rec {
     hash = "sha256-lC//xD+S8VB597rTcYscdat/ydUCq3nEjGAjQ7obMxY=";
   };
 
-  buildInputs = [ pyqt-builder ];
-
   nativeBuildInputs = [
     setuptools
     setuptools-scm
   ];
 
+  buildInputs = [
+    pyqt-builder
+  ];
+
   propagatedBuildInputs = [
     matplotlib
     orange-canvas-core
     pyqt5
     pyqtgraph
     typing-extensions
+  ] ++ lib.optionals stdenv.isDarwin [
+    appnope
   ];
 
+  # FIXME: checks must be disabled because they are lacking the qt env.
+  #        They fail like this, even if built and wrapped with all Qt and
+  #        runtime dependencies:
+  #
+  #     running install tests
+  #     qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
+  #     This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
+  #
+  #     Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.
+  #
+  # See also https://discourse.nixos.org/t/qt-plugin-path-unset-in-test-phase/
   doCheck = false;
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
index 134f0c7479f2..1939d5f03b06 100644
--- a/pkgs/development/python-modules/qasync/default.nix
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -6,6 +6,7 @@
 , setuptools
 , setuptools-scm
 , pyqt5
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -30,10 +31,20 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pyqt5 ];
 
-  doCheck = false;
-
   pythonImportsCheck = [ "qasync" ];
 
+  doCheck = true;
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  # FIXME Cannot get `test_qeventloop.py` to work, perhaps due to bad OS detection in test
+  # https://github.com/CabbageDevelopment/qasync/blob/master/tests/test_qeventloop.py
+  pytestFlagsArray = [
+    "tests/test_qthreadexec.py"
+  ];
+
   meta = with lib; {
     description = "Allows coroutines to be used in PyQt/PySide applications by providing an implementation \
       of the PEP 3156 event-loop";
