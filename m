From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Add myself as maintainer to added packages; Declutter new nix files
Date: Sat, 30 May 2020 12:22:35 +0000
Message-ID: <89213.patch.34b5abecfdf4@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213/commits/34b5abecfdf4cc886592374bb37e69bdee58c6e2
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    |  6 ++++++
 .../python-modules/datacache/default.nix           | 12 ++++--------
 .../python-modules/gffutils/default.nix            | 14 ++++++--------
 .../python-modules/gtfparse/default.nix            | 12 +++++-------
 .../python-modules/memoized-property/default.nix   |  9 ++-------
 .../python-modules/pybedtools/default.nix          | 10 +++++-----
 .../python-modules/pyensembl/default.nix           | 10 +++-------
 .../python-modules/scikit-plot/default.nix         |  4 +---
 .../python-modules/serializable/default.nix        |  5 ++---
 .../python-modules/tinytimer/default.nix           | 11 ++---------
 .../python-modules/typechecks/default.nix          | 10 ++--------
 11 files changed, 38 insertions(+), 65 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index be08c6fe9961..05a23c3689b9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5300,6 +5300,12 @@
     githubId = 99988;
     name = "Maarten Hoogendoorn";
   };
+  moritzs = {
+    name = "Moritz Schäfer";
+    email = "mail@moritzs.de";
+    github = "moritzschaefer";
+    githubId = 2714540;
+  };
   MostAwesomeDude = {
     email = "cds@corbinsimpson.com";
     github = "MostAwesomeDude";
diff --git a/pkgs/development/python-modules/datacache/default.nix b/pkgs/development/python-modules/datacache/default.nix
index 2150b3d805f1..39a190c81415 100644
--- a/pkgs/development/python-modules/datacache/default.nix
+++ b/pkgs/development/python-modules/datacache/default.nix
@@ -1,5 +1,5 @@
 { python, stdenv, buildPythonPackage, fetchPypi
-, pandas, appdirs, progressbar33, requests, typechecks, nose, mock}:
+, pandas, appdirs, progressbar33, requests, typechecks, mock}:
 
 buildPythonPackage rec {
   version = "1.1.5";
@@ -10,18 +10,14 @@ buildPythonPackage rec {
     sha256 = "b2ca31b2b9d3803a49645ab4f5b30fdd0820e833a81a6952b4ec3a68c8ee24a7";
   };
 
-  checkInputs = [ ];
-  propagatedBuildInputs = [ pandas appdirs progressbar33 requests typechecks nose mock ];
+  propagatedBuildInputs = [ pandas appdirs progressbar33 requests typechecks mock ];
 
-  checkPhase = ''
-      ${python.interpreter} -c 'import datacache'
-  '';
-
-  doCheck = true;
+  pythonImportsCheck = [ "datacache" ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/openvax/datacache";
     description = "Helpers for transparently downloading datasets";
     license = licenses.asl20;
+    maintainer = maintainers.moritzs;
   };
 }
diff --git a/pkgs/development/python-modules/gffutils/default.nix b/pkgs/development/python-modules/gffutils/default.nix
index 6b698ab1c0f4..5dc6536b0c52 100644
--- a/pkgs/development/python-modules/gffutils/default.nix
+++ b/pkgs/development/python-modules/gffutils/default.nix
@@ -12,18 +12,16 @@ buildPythonPackage rec {
   checkInputs = [ nose wget ];
   propagatedBuildInputs = [ pyfaidx six argh argcomplete simplejson ];
 
-  checkPhase = ''
-    # sh gffutils/test/data/download-large-annotation-files.sh
-    # nosetests
-    ${python.interpreter} -c 'import gffutils'
-  '';
-
-  # Tests require extra dependencies
-  doCheck = true;
+  # checkPhase = ''  # unfortunately fails
+  #   # sh gffutils/test/data/download-large-annotation-files.sh
+  #   # nosetests
+  # '';
+  pythonImportsCheck = [ "gffutils" ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/daler/gffutils";
     description = "GFF and GTF file manipulation and interconversion http://daler.github.io/gffutils";
     license = licenses.mit;
+    maintainer = maintainers.moritzs;
   };
 }
diff --git a/pkgs/development/python-modules/gtfparse/default.nix b/pkgs/development/python-modules/gtfparse/default.nix
index be60ed7d2e21..d0980bd0abd3 100644
--- a/pkgs/development/python-modules/gtfparse/default.nix
+++ b/pkgs/development/python-modules/gtfparse/default.nix
@@ -13,17 +13,15 @@ buildPythonPackage rec {
   checkInputs = [ nose six ];
   propagatedBuildInputs = [ numpy pandas ];
 
-  checkPhase = ''
-    # PYTHONPATH='test' nosetests # fails because six is not found
-    ${python.interpreter} -c 'import gtfparse'
-  '';
-
-  # Tests require extra dependencies
-  doCheck = true;
+  pythonImportsCheck = [ "gtfparse" ];
+  # checkPhase = ''
+  #   # PYTHONPATH='test' nosetests # fails because six is not found
+  # '';
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/openvax/gtfparse";
     description = " Parsing tools for GTF (gene transfer format) files ";
     license = licenses.asl20;
+    maintainer = maintainers.moritzs;
   };
 }
diff --git a/pkgs/development/python-modules/memoized-property/default.nix b/pkgs/development/python-modules/memoized-property/default.nix
index 4f115e93dff8..e6fd3d71cbda 100644
--- a/pkgs/development/python-modules/memoized-property/default.nix
+++ b/pkgs/development/python-modules/memoized-property/default.nix
@@ -9,18 +9,13 @@ buildPythonPackage rec {
     sha256 = "4be4d0209944b9b9b678dae9d7e312249fe2e6fb8bdc9bdaa1da4de324f0fcf5";
   };
 
-  checkInputs = [ ];
-  propagatedBuildInputs = [ ];
 
-  checkPhase = ''
-      ${python.interpreter} -c 'import memoized_property'
-  '';
-
-  doCheck = true;
+  pythonImportsCheck = [ "memoized_property" ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/estebistec/python-memoized-property";
     description = "A simple python decorator for defining properties that only run their fget function once ";
     license = licenses.bsd3;
+    maintainer = maintainers.moritzs;
   };
 }
diff --git a/pkgs/development/python-modules/pybedtools/default.nix b/pkgs/development/python-modules/pybedtools/default.nix
index 87aa43bb8db6..72cb7781a24f 100644
--- a/pkgs/development/python-modules/pybedtools/default.nix
+++ b/pkgs/development/python-modules/pybedtools/default.nix
@@ -13,17 +13,17 @@ buildPythonPackage rec {
   checkInputs = [ pytest numpydoc psutil pyyaml sphinx ];
   propagatedBuildInputs = [ numpy pandas pysam six zlib bash bedtools ];
 
-  checkPhase = ''
+  # checkPhase = ''
     # pytest -v --doctest-modules
-    # ${python.interpreter} -c 'import pybedtools'  # test and import do not work in checkPhase, because the built pyx file cannot be included
-  '';
+  # '';
+  pythonImportsCheck = [ "pybedtools" ];
 
-  # Tests require extra dependencies
-  doCheck = false;
+  doCheck = false;  # both pytest and import-test do not work in checkPhase because the built pyx file cannot be importet
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/daler/pybedtools";
     description = "Python wrapper -- and more -- for Aaron Quinlan's BEDTools (bioinformatics tools) http://daler.github.io/pybedtools";
     license = licenses.gpl2;
+    maintainer = maintainers.moritzs;
   };
 }
diff --git a/pkgs/development/python-modules/pyensembl/default.nix b/pkgs/development/python-modules/pyensembl/default.nix
index 88d36bdd4041..c034a2952787 100644
--- a/pkgs/development/python-modules/pyensembl/default.nix
+++ b/pkgs/development/python-modules/pyensembl/default.nix
@@ -10,19 +10,15 @@ buildPythonPackage rec {
     sha256 = "13dd05aba296e4acadb14de5a974e6f73834452851a36b9237917ae85b3e060f";
   };
 
-  checkInputs = [ ];
   propagatedBuildInputs = [ numpy pandas datacache six memoized-property gtfparse serializable tinytimer serializable ];
 
-  checkPhase = ''
-    ${python.interpreter} -c 'import pyensembl'  # fails only in build environment because pyensembl creates a file in root directory
-  '';
-
-  # Tests require extra dependencies
-  doCheck = false;
+  pythonImportsCheck = [ "pyensembl" ];
+  doCheck = false;  # import fails (only) in build environment because pyensembl creates a file in root directory
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/openvax/pyensembl";
     description = " Python interface to access reference genome features (such as genes, transcripts, and exons) from Ensembl ";
     license = licenses.asl20;
+    maintainer = maintainers.moritzs;
   };
 }
diff --git a/pkgs/development/python-modules/scikit-plot/default.nix b/pkgs/development/python-modules/scikit-plot/default.nix
index 333041db3eba..421de6b71cd5 100644
--- a/pkgs/development/python-modules/scikit-plot/default.nix
+++ b/pkgs/development/python-modules/scikit-plot/default.nix
@@ -18,12 +18,9 @@ buildPythonPackage rec {
     sha256 = "2c7948817fd2dc06879cfe3c1fdde56a8e71fa5ac626ffbe79f043650baa6242";
   };
 
-  buildInputs = [  ];
   checkInputs = [ nose ];
   propagatedBuildInputs = [ matplotlib scikitlearn scipy joblib ];
 
-  doCheck = true;
-
   checkPhase = ''
     nosetests
   '';
@@ -32,5 +29,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/reiinakano/scikit-plot";
     description = "An intuitive library to add plotting functionality to scikit-learn objects. ";
     license = licenses.mit;
+    maintainer = maintainers.moritzs;
   };
 }
diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index ef166755fad0..cafd31d01d27 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -1,5 +1,6 @@
 { stdenv, buildPythonPackage, fetchPypi,
 typechecks, six, simplejson, nose}:
+
 buildPythonPackage rec {
   version = "0.2.1";
   pname = "serializable";
@@ -16,12 +17,10 @@ buildPythonPackage rec {
     nosetests
   '';
 
-  # Tests require extra dependencies
-  doCheck = true;
-
   meta = with stdenv.lib; {
     homepage = "https://github.com/iskandr/serializable";
     description = "Base class with serialization methods for user-defined Python objects";
     license = licenses.asl20;
+    maintainer = maintainers.moritzs;
   };
 }
diff --git a/pkgs/development/python-modules/tinytimer/default.nix b/pkgs/development/python-modules/tinytimer/default.nix
index cc6b25404144..babd5f373b04 100644
--- a/pkgs/development/python-modules/tinytimer/default.nix
+++ b/pkgs/development/python-modules/tinytimer/default.nix
@@ -9,19 +9,12 @@ buildPythonPackage rec {
     sha256 = "6ad13c8f01ab6094e58081a5367ffc4c5831f2d6b29034d2434d8ae106308fa5";
   };
 
-  checkInputs = [ ];
-  propagatedBuildInputs = [ ];
-
-  checkPhase = ''
-    ${python.interpreter} -c 'import tinytimer'
-  '';
-
-  # Tests require extra dependencies
-  doCheck = true;
+  pythonImportsCheck = [ "tinytimer" ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/iskandr/tinytimer";
     description = "Tiny Python benchmarking library";
     license = licenses.asl20;
+    maintainer = maintainers.moritzs;
   };
 }
diff --git a/pkgs/development/python-modules/typechecks/default.nix b/pkgs/development/python-modules/typechecks/default.nix
index 2a72d0e406a5..2b1d9cc62861 100644
--- a/pkgs/development/python-modules/typechecks/default.nix
+++ b/pkgs/development/python-modules/typechecks/default.nix
@@ -9,18 +9,12 @@ buildPythonPackage rec {
     sha256 = "7d801a6018f60d2a10aa3debc3af65f590c96c455de67159f39b9b183107c83b";
   };
 
-  checkInputs = [ ];
-  propagatedBuildInputs = [ ];
-
-  checkPhase = ''
-      ${python.interpreter} -c 'import typechecks'
-  '';
-
-  doCheck = true;
+  pythonImportsCheck = [ "typechecks" ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/openvax/typechecks";
     description = "Helper functions for runtime type checking";
     license = licenses.asl20;
+    maintainer = maintainers.moritzs;
   };
 }
