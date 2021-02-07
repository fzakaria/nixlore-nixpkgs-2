From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] python.pkgs.fenics: explicitly name python deps & pytestCheckHook
Date: Sun, 07 Feb 2021 04:40:46 +0000
Message-ID: <112262.patch.99c015032db4@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/99c015032db49223ba3832df382f798fbf9d3661
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python.pkgs.fenics: get licenses correct
---
 .../python-modules/dijitso/default.nix        | 18 ++++++------
 .../python-modules/fenics/default.nix         |  3 +-
 .../python-modules/ffc/default.nix            | 24 +++++++++-------
 .../python-modules/fiat/default.nix           | 28 +++++++++----------
 .../python-modules/ufl/default.nix            | 16 +++++------
 5 files changed, 47 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/python-modules/dijitso/default.nix b/pkgs/development/python-modules/dijitso/default.nix
index 8048e6573087..e3ad48091ef1 100644
--- a/pkgs/development/python-modules/dijitso/default.nix
+++ b/pkgs/development/python-modules/dijitso/default.nix
@@ -1,11 +1,14 @@
 { stdenv
 , lib
 , fetchurl
-, python3Packages
+, buildPythonPackage
+, numpy
+, six
+, pytestCheckHook
 , dolfin
 }:
 
-python3Packages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "dijitso";
   inherit (dolfin) version;
 
@@ -14,18 +17,15 @@ python3Packages.buildPythonPackage rec {
     sha256 = "1ncgbr0bn5cvv16f13g722a0ipw6p9y6p4iasxjziwsp8kn5x97a";
   };
 
-  propagatedBuildInputs = with python3Packages; [ numpy six ];
-  checkInputs = with python3Packages; [ pytest ];
+  propagatedBuildInputs =[ numpy six ];
 
   preCheck = ''
     export HOME=$PWD
   '';
 
-  checkPhase = ''
-    runHook preCheck
-    py.test test/
-    runHook postCheck
-  '';
+  checkInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "test/" ];
 
   pythonImportsCheck = [ "dijitso" ];
 
diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
index d9e31492c418..2d9f0744efc0 100644
--- a/pkgs/development/python-modules/fenics/default.nix
+++ b/pkgs/development/python-modules/fenics/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ stdenv
+, lib
 , fetchurl
 , buildPythonPackage
 , isPy27
diff --git a/pkgs/development/python-modules/ffc/default.nix b/pkgs/development/python-modules/ffc/default.nix
index ed1aa9aa8f69..c31fbd53a775 100644
--- a/pkgs/development/python-modules/ffc/default.nix
+++ b/pkgs/development/python-modules/ffc/default.nix
@@ -1,12 +1,19 @@
 { stdenv
 , lib
 , fetchurl
-, python3Packages
+, buildPythonPackage
+, pybind11
+, dijitso
+, fiat
+, numpy
+, six
+, sympy
+, ufl
+, setuptools
+, pytestCheckHook
 , dolfin
 }:
 
-with python3Packages;
-
 buildPythonPackage rec {
   pname = "ffc";
   inherit (dolfin) version;
@@ -30,18 +37,15 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  checkInputs = [ pytest ];
+  checkInputs = [ pytestCheckHook ];
 
   preCheck = ''
     export HOME=$PWD
-    rm test/unit/ufc/finite_element/test_evaluate.py
   '';
 
-  checkPhase = ''
-    runHook preCheck
-    py.test test/unit/
-    runHook postCheck
-  '';
+  disabledTests = [ "test_evalute" ];
+
+  pytestFlagsArray = [ "test/" ];
 
   pythonImportsCheck = [ "ffc" ];
 
diff --git a/pkgs/development/python-modules/fiat/default.nix b/pkgs/development/python-modules/fiat/default.nix
index f53fecbcfe29..8a3d5227f9c3 100644
--- a/pkgs/development/python-modules/fiat/default.nix
+++ b/pkgs/development/python-modules/fiat/default.nix
@@ -1,11 +1,15 @@
 { stdenv
 , lib
 , fetchurl
-, python3Packages
+, buildPythonPackage
+, numpy
+, sympy
+, six
+, pytestCheckHook
 , dolfin
 }:
 
-python3Packages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "fiat";
   inherit (dolfin) version;
 
@@ -14,23 +18,19 @@ python3Packages.buildPythonPackage rec {
     sha256 = "1sbi0fbr7w9g9ajr565g3njxrc3qydqjy3334vmz5xg0rd3106il";
   };
 
-  propagatedBuildInputs = with python3Packages; [ numpy six sympy ];
+  propagatedBuildInputs = [ numpy six sympy ];
 
-  checkInputs = with python3Packages; [ pytest ];
+  checkInputs = [ pytestCheckHook ];
 
-  preCheck = ''
+  disabledTests = [
     # Workaround pytest 4.6.3 issue.
     # See: https://bitbucket.org/fenics-project/fiat/pull-requests/59
-    rm test/unit/test_quadrature.py
-    rm test/unit/test_reference_element.py
-    rm test/unit/test_fiat.py
-  '';
+    "test_quadrature"
+    "test_reference_element"
+    "tes_fiat"
+  ];
 
-  checkPhase = ''
-    runHook preCheck
-    py.test test/unit/
-    runHook postCheck
-  '';
+  pytestFlagsArray = [ "test/unit/" ];
 
   meta = with lib; {
     description = "Automatic generation of arbitrary order instances of the Lagrange elements on lines, triangles, and tetrahedra";
diff --git a/pkgs/development/python-modules/ufl/default.nix b/pkgs/development/python-modules/ufl/default.nix
index 7cd3a4b19308..6dbf92209dbf 100644
--- a/pkgs/development/python-modules/ufl/default.nix
+++ b/pkgs/development/python-modules/ufl/default.nix
@@ -1,11 +1,15 @@
 { stdenv
 , lib
 , fetchurl
+, buildPythonPackage
 , python3Packages
+, numpy
+, six
+, pytestCheckHook
 , dolfin
 }:
 
-python3Packages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "ufl";
   inherit (dolfin) version;
 
@@ -14,15 +18,11 @@ python3Packages.buildPythonPackage rec {
     sha256 = "04daxwg4y9c51sdgvwgmlc82nn0fjw7i2vzs15ckdc7dlazmcfi1";
   };
 
-  propagatedBuildInputs = with python3Packages; [ numpy six ];
+  propagatedBuildInputs = [ numpy six ];
 
-  checkInputs = with python3Packages; [ pytest ];
+  checkInputs = [ pytestCheckHook ];
 
-  checkPhase = ''
-    runHook preCheck
-    py.test test/
-    runHook postCheck
-  '';
+  pytestFlagsArray = [ "test/" ];
 
   pythonImportsCheck = [ "ufl" ];
 
