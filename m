From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python.pkgs.pikepdf: 1.18.0 -> 2.2.0
Date: Sat, 05 Dec 2020 14:04:49 +0000
Message-ID: <105977.patch.eb3106a6437c@nixpkgs.nixlore.dev>
In-Reply-To: <105977@nixpkgs.nixlore.dev>
References: <105977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105977/commits/eb3106a6437cd2a78fe930c8cac84a2bd45aadb0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pikepdf/default.nix        | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index 3db9a2642c7c..c7a5d91b81ea 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -1,6 +1,5 @@
 { attrs
 , buildPythonPackage
-, defusedxml
 , fetchPypi
 , hypothesis
 , isPy3k
@@ -12,8 +11,11 @@
 , pytest-timeout
 , pytest_xdist
 , pytestrunner
+, pytestcov
 , python-xmp-toolkit
 , python3
+, wheel
+, python-dateutil
 , qpdf
 , setuptools-scm-git-archive
 , setuptools_scm
@@ -22,14 +24,23 @@
 
 buildPythonPackage rec {
   pname = "pikepdf";
-  version = "1.18.0";
+  version = "2.2.0";
   disabled = ! isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4d0840a5c16b535f9b6e56fb4421a43f88760e6cabcf7fd44bdd0436107b61dc";
+    sha256 = "dDAKMsQbPVeHcvaTPyOoixn3RIQYXnHlIlzi9+pa6ng=";
   };
 
+  # We are not sure why these deps are pinned in setup.py, but it seems pikepdf
+  # works without them updated. https://github.com/NixOS/nixpkgs/issues/105974
+  # is where the update to wheel is tracked. Should be removed at some point
+  # since wheel is updated in staging
+  preConfigure = ''
+    sed -i 's/wheel >= 0.35/wheel/g' setup.py
+    sed -i 's/setuptools >= 50/setuptools/g' setup.py
+  '';
+
   buildInputs = [
     pybind11
     qpdf
@@ -38,6 +49,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     setuptools-scm-git-archive
     setuptools_scm
+    wheel
   ];
 
   checkInputs = [
@@ -47,12 +59,13 @@ buildPythonPackage rec {
     pytest
     pytest-helpers-namespace
     pytest-timeout
+    pytestcov
     pytest_xdist
     pytestrunner
     python-xmp-toolkit
   ];
 
-  propagatedBuildInputs = [ defusedxml lxml ];
+  propagatedBuildInputs = [ python-dateutil lxml ];
 
   postPatch = ''
     sed -i \
