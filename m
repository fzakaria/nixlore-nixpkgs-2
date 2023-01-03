From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] orange3: try to make tests work
Date: Tue, 03 Jan 2023 22:00:38 +0000
Message-ID: <208939.patch.b76cb1a32c60@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/b76cb1a32c602e4bff96a3fb06f30f27a5ece0fc
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/orange3/default.nix        | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
index d56d95e5d104..bbd099b3f285 100644
--- a/pkgs/development/python-modules/orange3/default.nix
+++ b/pkgs/development/python-modules/orange3/default.nix
@@ -3,6 +3,7 @@
 , pythonOlder
 , fetchFromGitHub
 , pyqt-builder
+, libsForQt5
 , setuptools
 , setuptools-scm
 , baycomp
@@ -10,20 +11,28 @@
 , chardet
 , cython
 , httpx
+, joblib
 , keyring
 , keyrings-alt
+, matplotlib
+, numpy
 , openpyxl
 , opentsne
 , orange-canvas-core
 , orange-widget-base
 , pandas
+, pyqt5
+, pyqtwebengine
 , pyqtgraph
 , python-louvain
 , pyyaml
 , qtconsole
+, scikit-learn
+, scipy
 , serverfiles
 , xlrd
 , XlsxWriter
+, xgboost
 }:
 
 buildPythonPackage rec {
@@ -42,6 +51,7 @@ buildPythonPackage rec {
   buildInputs = [ pyqt-builder ];
 
   nativeBuildInputs = [
+    libsForQt5.qt5.wrapQtAppsHook
     setuptools
     setuptools-scm
   ];
@@ -52,26 +62,43 @@ buildPythonPackage rec {
     chardet
     cython
     httpx
+    joblib
     keyring
     keyrings-alt
+    matplotlib
+    numpy
     openpyxl
     opentsne
     orange-canvas-core
     orange-widget-base
     pandas
+    pyqt5
     pyqtgraph
+    pyqtwebengine
     python-louvain
     pyyaml
     qtconsole
+    scikit-learn
+    scipy
     serverfiles
     xlrd
     XlsxWriter
   ];
 
-  doCheck = false;
+  enableParallelBuilding = true;
 
   pythonImportsCheck = [ "Orange" ];
 
+  doCheck = false;
+
+  checkInputs = [
+    xgboost
+  ];
+
+  checkPhase = ''
+    python -m unittest Orange.tests Orange.widgets.tests
+  '';
+
   meta = with lib; {
     description = "A data mining and visualization toolbox for novice and expert alike";
     homepage = "https://orangedatamining.com/";
