From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.numba: relax setuptools constraint
Date: Sun, 25 Sep 2022 18:41:10 +0000
Message-ID: <192923.patch.ac4af6c1f88b@nixpkgs.nixlore.dev>
In-Reply-To: <192923@nixpkgs.nixlore.dev>
References: <192923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192923/commits/ac4af6c1f88b0ac41c080b8034f724dac93d5490
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numba/default.nix          | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index d5404954683a..2ca0e08ba5b1 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -5,10 +5,11 @@
 , fetchPypi
 , python
 , buildPythonPackage
+, setuptools
 , numpy
 , llvmlite
-, setuptools
 , libcxx
+, importlib-metadata
 , substituteAll
 
 # CUDA-only dependencies:
@@ -24,6 +25,7 @@ let
 in buildPythonPackage rec {
   version = "0.56.2";
   pname = "numba";
+  format = "setuptools";
   disabled = pythonOlder "3.6" || pythonAtLeast "3.11";
 
   src = fetchPypi {
@@ -32,29 +34,27 @@ in buildPythonPackage rec {
   };
 
   postPatch = ''
-    # numpy
     substituteInPlace setup.py \
-      --replace "1.23" "2"
-
-    substituteInPlace numba/__init__.py \
-      --replace "(1, 22)" "(2, 0)"
+      --replace "setuptools<60" "setuptools"
   '';
 
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
 
+  nativeBuildInputs = lib.optional cudaSupport [
+    addOpenGLRunpath
+  ];
+
   propagatedBuildInputs = [
     numpy
     llvmlite
     setuptools
+  ] ++ lib.optionals (pythonOlder "3.9") [
+    importlib-metadata
   ] ++ lib.optionals cudaSupport [
     cudatoolkit
     cudatoolkit.lib
   ];
 
-  nativeBuildInputs = lib.optional cudaSupport [
-    addOpenGLRunpath
-  ];
-
   patches = lib.optionals cudaSupport [
     (substituteAll {
       src = ./cuda_path.patch;
