From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Add checks for python modules
Date: Sat, 30 May 2020 12:22:33 +0000
Message-ID: <89213.patch.33d790395e93@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213/commits/33d790395e934c9d04c0b421159592c404a4704b
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/datacache/default.nix |  6 +++---
 pkgs/development/python-modules/gffutils/default.nix | 11 +++++++----
 pkgs/development/python-modules/gtfparse/default.nix | 12 +++++++-----
 .../python-modules/memoized-property/default.nix     |  6 +++---
 .../python-modules/pybedtools/default.nix            | 11 ++++++-----
 .../development/python-modules/pyensembl/default.nix |  3 ++-
 .../python-modules/scikit-plot/default.nix           |  8 ++++----
 .../python-modules/serializable/default.nix          |  7 ++++---
 .../development/python-modules/tinytimer/default.nix |  5 +++--
 .../python-modules/typechecks/default.nix            |  6 +++---
 10 files changed, 42 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/datacache/default.nix b/pkgs/development/python-modules/datacache/default.nix
index fa2160057433..2150b3d805f1 100644
--- a/pkgs/development/python-modules/datacache/default.nix
+++ b/pkgs/development/python-modules/datacache/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi
+{ python, stdenv, buildPythonPackage, fetchPypi
 , pandas, appdirs, progressbar33, requests, typechecks, nose, mock}:
 
 buildPythonPackage rec {
@@ -14,10 +14,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ pandas appdirs progressbar33 requests typechecks nose mock ];
 
   checkPhase = ''
+      ${python.interpreter} -c 'import datacache'
   '';
 
-  # Tests require extra dependencies
-  doCheck = false;
+  doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/openvax/datacache";
diff --git a/pkgs/development/python-modules/gffutils/default.nix b/pkgs/development/python-modules/gffutils/default.nix
index cced12f2425c..6b698ab1c0f4 100644
--- a/pkgs/development/python-modules/gffutils/default.nix
+++ b/pkgs/development/python-modules/gffutils/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, buildPythonPackage, fetchPypi
-, pyfaidx, six, argh, argcomplete, simplejson }:
+{ python, stdenv, buildPythonPackage, fetchPypi
+, pyfaidx, six, argh, argcomplete, simplejson, nose, wget }:
 buildPythonPackage rec {
   version = "0.10.1";
   pname = "gffutils";
@@ -9,14 +9,17 @@ buildPythonPackage rec {
     sha256 = "a8fc39006d7aa353147238160640e2210b168f7849cb99896be3fc9441e351cb";
   };
 
-  checkInputs = [ ];
+  checkInputs = [ nose wget ];
   propagatedBuildInputs = [ pyfaidx six argh argcomplete simplejson ];
 
   checkPhase = ''
+    # sh gffutils/test/data/download-large-annotation-files.sh
+    # nosetests
+    ${python.interpreter} -c 'import gffutils'
   '';
 
   # Tests require extra dependencies
-  doCheck = false;
+  doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/daler/gffutils";
diff --git a/pkgs/development/python-modules/gtfparse/default.nix b/pkgs/development/python-modules/gtfparse/default.nix
index a612f438f976..be60ed7d2e21 100644
--- a/pkgs/development/python-modules/gtfparse/default.nix
+++ b/pkgs/development/python-modules/gtfparse/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, buildPythonPackage, fetchPypi
-, numpy, pandas }:
+{ python, stdenv, buildPythonPackage, fetchPypi
+, numpy, pandas, nose, six }:
 
 buildPythonPackage rec {
   version = "1.2.0";
@@ -10,14 +10,16 @@ buildPythonPackage rec {
     sha256 = "2f27aa2b87eb43d613edabf27f9c11147dc595c8683b440ac1d88e9acdb85873";
   };
 
-  checkInputs = [ ];
-  propagatedBuildInputs = [ numpy pandas];
+  checkInputs = [ nose six ];
+  propagatedBuildInputs = [ numpy pandas ];
 
   checkPhase = ''
+    # PYTHONPATH='test' nosetests # fails because six is not found
+    ${python.interpreter} -c 'import gtfparse'
   '';
 
   # Tests require extra dependencies
-  doCheck = false;
+  doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/openvax/gtfparse";
diff --git a/pkgs/development/python-modules/memoized-property/default.nix b/pkgs/development/python-modules/memoized-property/default.nix
index 1afb4855708c..4f115e93dff8 100644
--- a/pkgs/development/python-modules/memoized-property/default.nix
+++ b/pkgs/development/python-modules/memoized-property/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi }:
+{ python, stdenv, buildPythonPackage, fetchPypi }:
 
 buildPythonPackage rec {
   version = "1.0.3";
@@ -13,10 +13,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ ];
 
   checkPhase = ''
+      ${python.interpreter} -c 'import memoized_property'
   '';
 
-  # Tests require extra dependencies
-  doCheck = false;
+  doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/estebistec/python-memoized-property";
diff --git a/pkgs/development/python-modules/pybedtools/default.nix b/pkgs/development/python-modules/pybedtools/default.nix
index 40cdab1ddc1a..ffd78193c49d 100644
--- a/pkgs/development/python-modules/pybedtools/default.nix
+++ b/pkgs/development/python-modules/pybedtools/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, buildPythonPackage, fetchPypi, numpy, pandas, pysam, six,
-  pytest, numpydoc, pathlib, psutil, pyyaml, sphinx, zlib
+{ bash, stdenv, buildPythonPackage, fetchPypi, numpy, pandas, pysam, six,
+  pytest, numpydoc, psutil, pyyaml, sphinx, zlib, python
 }:
 buildPythonPackage rec {
   version = "0.8.1";
@@ -10,11 +10,12 @@ buildPythonPackage rec {
     sha256 = "c035e078617f94720eb627e20c91f2377a7bd9158a137872a6ac88f800898593";
   };
 
-  checkInputs = [ pytest numpydoc pathlib psutil pyyaml sphinx ];
-  propagatedBuildInputs = [ numpy pandas pysam six zlib ];
+  checkInputs = [ pytest numpydoc psutil pyyaml sphinx ];
+  propagatedBuildInputs = [ numpy pandas pysam six zlib bash ];
 
   checkPhase = ''
-    pytest -v -doctest-modules
+    # pytest -v --doctest-modules
+    # ${python.interpreter} -c 'import pybedtools'  # test and import do not work in checkPhase, because the built pyx file cannot be included
   '';
 
   # Tests require extra dependencies
diff --git a/pkgs/development/python-modules/pyensembl/default.nix b/pkgs/development/python-modules/pyensembl/default.nix
index f04ef79f6c47..88d36bdd4041 100644
--- a/pkgs/development/python-modules/pyensembl/default.nix
+++ b/pkgs/development/python-modules/pyensembl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi
+{ python, stdenv, buildPythonPackage, fetchPypi
 , numpy, pandas, datacache, six, memoized-property, gtfparse, serializable, tinytimer, setuptools }:
 
 buildPythonPackage rec {
@@ -14,6 +14,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ numpy pandas datacache six memoized-property gtfparse serializable tinytimer serializable ];
 
   checkPhase = ''
+    ${python.interpreter} -c 'import pyensembl'  # fails only in build environment because pyensembl creates a file in root directory
   '';
 
   # Tests require extra dependencies
diff --git a/pkgs/development/python-modules/scikit-plot/default.nix b/pkgs/development/python-modules/scikit-plot/default.nix
index bf7d260d28cc..333041db3eba 100644
--- a/pkgs/development/python-modules/scikit-plot/default.nix
+++ b/pkgs/development/python-modules/scikit-plot/default.nix
@@ -5,7 +5,7 @@
 , scipy
 , scikitlearn
 , joblib
-, pytest
+, nose
 , python
 }:
 
@@ -19,13 +19,13 @@ buildPythonPackage rec {
   };
 
   buildInputs = [  ];
-  checkInputs = [ pytest ];
+  checkInputs = [ nose ];
   propagatedBuildInputs = [ matplotlib scikitlearn scipy joblib ];
 
-  doCheck = false;
+  doCheck = true;
 
   checkPhase = ''
-    pytest scikitplot/tests
+    nosetests
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index 7aa2060ab065..ef166755fad0 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonPackage, fetchPypi,
-typechecks, six, simplejson}:
+typechecks, six, simplejson, nose}:
 buildPythonPackage rec {
   version = "0.2.1";
   pname = "serializable";
@@ -9,14 +9,15 @@ buildPythonPackage rec {
     sha256 = "ec604e5df0c1236c06d190043a407495c4412dd6b6fd3b45a8514518173ed961";
   };
 
-  checkInputs = [ ];
+  checkInputs = [ nose ];
   propagatedBuildInputs = [ typechecks six simplejson ];
 
   checkPhase = ''
+    nosetests
   '';
 
   # Tests require extra dependencies
-  doCheck = false;
+  doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/iskandr/serializable";
diff --git a/pkgs/development/python-modules/tinytimer/default.nix b/pkgs/development/python-modules/tinytimer/default.nix
index abeca46a4932..cc6b25404144 100644
--- a/pkgs/development/python-modules/tinytimer/default.nix
+++ b/pkgs/development/python-modules/tinytimer/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi }:
+{ python, stdenv, buildPythonPackage, fetchPypi }:
 
 buildPythonPackage rec {
   version = "0.0.0";
@@ -13,10 +13,11 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ ];
 
   checkPhase = ''
+    ${python.interpreter} -c 'import tinytimer'
   '';
 
   # Tests require extra dependencies
-  doCheck = false;
+  doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/iskandr/tinytimer";
diff --git a/pkgs/development/python-modules/typechecks/default.nix b/pkgs/development/python-modules/typechecks/default.nix
index 16004d1c038f..2a72d0e406a5 100644
--- a/pkgs/development/python-modules/typechecks/default.nix
+++ b/pkgs/development/python-modules/typechecks/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi }:
+{ python, stdenv, buildPythonPackage, fetchPypi }:
 
 buildPythonPackage rec {
   version = "0.1.0";
@@ -13,10 +13,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ ];
 
   checkPhase = ''
+      ${python.interpreter} -c 'import typechecks'
   '';
 
-  # Tests require extra dependencies
-  doCheck = false;
+  doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/openvax/typechecks";
