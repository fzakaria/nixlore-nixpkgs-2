From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.gensim:disable on older Python releases
Date: Mon, 02 May 2022 16:39:02 +0000
Message-ID: <171285.patch.6870929ad1ff@nixpkgs.nixlore.dev>
In-Reply-To: <171285@nixpkgs.nixlore.dev>
References: <171285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171285/commits/6870929ad1ffa5b78cf613b66e389ce949fc3b95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix license
- update inputs
- add pythonImportsCheck
---
 .../python-modules/gensim/default.nix         | 55 ++++++++++++-------
 1 file changed, 36 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index 3249fd83e78a..06d645e13c6e 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -1,43 +1,60 @@
 { lib
 , buildPythonPackage
+, cython
 , fetchPypi
+, mock
 , numpy
-, six
 , scipy
 , smart-open
-, scikit-learn, testfixtures, unittest2
-, isPy3k
+, testfixtures
+, pyemd
+, pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "gensim";
   version = "4.2.0";
-  disabled = !isPy3k;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-mV69KXCjHUfBAKqsECEvR+K/EuKwZTbTiIPJUf807vE=";
+    hash = "sha256-mV69KXCjHUfBAKqsECEvR+K/EuKwZTbTiIPJUf807vE=";
   };
 
-  propagatedBuildInputs = [ smart-open numpy six scipy ];
+  nativeBuildInputs = [ 
+    cython
+  ];
+
+  propagatedBuildInputs = [
+    smart-open
+    numpy
+    scipy
+  ];
 
-  checkInputs = [ scikit-learn testfixtures unittest2 ];
+  checkInputs = [
+    mock
+    pyemd
+    pytestCheckHook
+  ];
 
-  # Two tests fail.
-  #
-  # ERROR: testAddMorphemesToEmbeddings (gensim.test.test_varembed_wrapper.TestVarembed)
-  # ImportError: Could not import morfessor.
-  # This package is not in nix
-  #
-  # ERROR: testWmdistance (gensim.test.test_fasttext_wrapper.TestFastText)
-  # ImportError: Please install pyemd Python package to compute WMD.
-  # This package is not in nix
+  pythonImportsCheck = [
+    "gensim"
+  ];
+
+  # Test setup takes several minutes
   doCheck = false;
 
-  meta = {
+  pytestFlagsArray = [
+    "gensim/test"
+  ];
+
+  meta = with lib; {
     description = "Topic-modelling library";
     homepage = "https://radimrehurek.com/gensim/";
-    license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ jyp ];
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ jyp ];
   };
 }
