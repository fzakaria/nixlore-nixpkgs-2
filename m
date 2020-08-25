From: "Rakesh Gupta" <rakesh.gupta@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Moved numpy Override to inside TF
Date: Tue, 25 Aug 2020 11:49:54 +0000
Message-ID: <96273.patch.b35b8a32c0ff@nixpkgs.nixlore.dev>
In-Reply-To: <96273@nixpkgs.nixlore.dev>
References: <96273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96273/commits/b35b8a32c0ffbcf861fff00501da19d83b0f095a
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpy/1.18.5.nix           | 94 -------------------
 .../python-modules/tensorflow/1/default.nix   | 24 ++++-
 pkgs/top-level/python-packages.nix            |  5 +-
 3 files changed, 22 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/development/python-modules/numpy/1.18.5.nix

diff --git a/pkgs/development/python-modules/numpy/1.18.5.nix b/pkgs/development/python-modules/numpy/1.18.5.nix
deleted file mode 100644
index 0c9bac973203..000000000000
--- a/pkgs/development/python-modules/numpy/1.18.5.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{ lib
-, fetchPypi
-, python
-, buildPythonPackage
-, gfortran
-, pytest
-, blas
-, lapack
-, writeTextFile
-, isPyPy
-, cython
-, setuptoolsBuildHook
- }:
-
-assert (!blas.isILP64) && (!lapack.isILP64);
-
-let
-  cfg = writeTextFile {
-    name = "site.cfg";
-    text = (lib.generators.toINI {} {
-      ${blas.implementation} = {
-        include_dirs = "${lib.getDev blas}/include:${lib.getDev lapack}/include";
-        library_dirs = "${blas}/lib:${lapack}/lib";
-        libraries = "lapack,lapacke,blas,cblas";
-      };
-      lapack = {
-        include_dirs = "${lib.getDev lapack}/include";
-        library_dirs = "${lapack}/lib";
-      };
-      blas = {
-        include_dirs = "${lib.getDev blas}/include";
-        library_dirs = "${blas}/lib";
-      };
-    });
-  };
-in buildPythonPackage rec {
-  pname = "numpy";
-  version = "1.18.5";
-  format = "pyproject.toml";
-
-  src = fetchPypi {
-    inherit pname version;
-    extension = "zip";
-    sha256 = "34e96e9dae65c4839bd80012023aadd6ee2ccb73ce7fdf3074c62f301e63120b";
-  };
-
-  nativeBuildInputs = [ gfortran pytest cython setuptoolsBuildHook ];
-  buildInputs = [ blas lapack ];
-
-  patches = lib.optionals python.hasDistutilsCxxPatch [
-    # We patch cpython/distutils to fix https://bugs.python.org/issue1222585
-    # Patching of numpy.distutils is needed to prevent it from undoing the
-    # patch to distutils.
-    ./numpy-distutils-C++.patch
-  ];
-
-  preConfigure = ''
-    sed -i 's/-faltivec//' numpy/distutils/system_info.py
-    export NPY_NUM_BUILD_JOBS=$NIX_BUILD_CORES
-  '';
-
-  preBuild = ''
-    ln -s ${cfg} site.cfg
-  '';
-
-  enableParallelBuilding = true;
-
-  doCheck = !isPyPy; # numpy 1.16+ hits a bug in pypy's ctypes, using either numpy or pypy HEAD fixes this (https://github.com/numpy/numpy/issues/13807)
-
-  checkPhase = ''
-    runHook preCheck
-    pushd dist
-    ${python.interpreter} -c 'import numpy; numpy.test("fast", verbose=10)'
-    popd
-    runHook postCheck
-  '';
-
-  passthru = {
-    # just for backwards compatibility
-    blas = blas.provider;
-    blasImplementation = blas.implementation;
-    inherit cfg;
-  };
-
-  # Disable test
-  # - test_large_file_support: takes a long time and can cause the machine to run out of disk space
-  NOSE_EXCLUDE="test_large_file_support";
-
-  meta = {
-    description = "Scientific tools for Python";
-    homepage = "https://numpy.org/";
-    maintainers = with lib.maintainers; [ fridh ];
-  };
-}
diff --git a/pkgs/development/python-modules/tensorflow/1/default.nix b/pkgs/development/python-modules/tensorflow/1/default.nix
index 4dc5c57070d1..541f3ef62b91 100644
--- a/pkgs/development/python-modules/tensorflow/1/default.nix
+++ b/pkgs/development/python-modules/tensorflow/1/default.nix
@@ -41,6 +41,24 @@ assert mklSupport -> mkl != null;
 
 let
   withTensorboard = pythonOlder "3.6";
+  py = python.override {
+    packageOverrides = self: super: {
+      numpy = super.numpy.overridePythonAttrs (oldAttrs: rec {
+          pname = "numpy";
+          version = "1.18.5";
+          src = oldAttrs.src.override {
+            inherit pname version;
+            extension = "zip";
+            sha256 = "34e96e9dae65c4839bd80012023aadd6ee2ccb73ce7fdf3074c62f301e63120b";
+          };
+        });
+        py-multihash = super.py-multihash.overridePythonAttrs (attrs: {
+          postPatch = ''
+            substituteInPlace setup.py --replace "'base58>=1.0.2,<2.0'," "'base58',"
+          '';
+        });
+      };
+    };
 
   cudatoolkit_joined = symlinkJoin {
     name = "${cudatoolkit.name}-merged";
@@ -78,7 +96,7 @@ let
 
   pythonEnv = python.withPackages (_:
     [ # python deps needed during wheel build time (not runtime, see the buildPythonPackage part for that)
-      numpy
+      py.pkgs.numpy
       keras-preprocessing
       protobuf
       wrapt
@@ -375,7 +393,7 @@ in buildPythonPackage {
     google-pasta
     keras-applications
     keras-preprocessing
-    numpy
+    py.pkgs.numpy
     six
     protobuf
     tensorflow-estimator_1
@@ -413,7 +431,7 @@ in buildPythonPackage {
     sess.run(hello)
 
     # Fit a simple model to random data
-    import numpy as np
+    import py.pkgs.numpy as np
     np.random.seed(0)
     tf.random.set_random_seed(0)
     model = tf.keras.models.Sequential([
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 885c6af78049..15f31725d524 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5113,8 +5113,6 @@ in {
     else
       callPackage ../development/python-modules/numpy { };
 
-  numpy_1_18_5 = callPackage ../development/python-modules/numpy/1.18.5.nix { };
-
   numpydoc = callPackage ../development/python-modules/numpydoc { };
 
   numpy-stl = callPackage ../development/python-modules/numpy-stl { };
@@ -7368,7 +7366,6 @@ in {
     cudnn = pkgs.cudnn_cudatoolkit_10;
     nccl = pkgs.nccl_cudatoolkit_10;
     openssl = pkgs.openssl_1_1;
-    numpy = numpy_1_18_5;
     inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
   };
 
@@ -7854,7 +7851,7 @@ in {
   rxv     = callPackage ../development/python-modules/rxv     { };
 
   userpath = callPackage ../development/python-modules/userpath { };
-  
+
   pooch = callPackage ../development/python-modules/pooch {};
 
 });
