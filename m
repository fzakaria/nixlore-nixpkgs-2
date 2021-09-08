From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Wed, 08 Sep 2021 05:35:12 +0000
Message-ID: <137069.patch.b2e05d482a35@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/b2e05d482a3503c93fd44c05ddfe7a0c0b86f3c1
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/default.nix     | 58 ++++++++++++-------
 pkgs/top-level/python-packages.nix            |  8 ++-
 2 files changed, 42 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index c077265bf632..1654dd4b60f9 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -3,11 +3,27 @@
 # Python deps
 , buildPythonPackage, pythonOlder, pythonAtLeast, python
 # Python libraries
-, numpy, tensorflow-tensorboard_2, absl-py
-, future, setuptools, wheel, keras-preprocessing, google-pasta
-, opt-einsum, astunparse, h5py
-, termcolor, grpcio, six, wrapt, protobuf, tensorflow-estimator_2
-, dill, flatbuffers-python, tblib, typing-extensions
+, absl-py
+, astunparse
+, dill
+, flatbuffers-python
+, google-pasta
+, grpcio
+, h5py
+, Keras
+, keras-preprocessing
+, numpy
+, opt-einsum
+, protobuf
+, setuptools
+, six
+, tblib
+, tensorflow-estimator_2
+, tensorflow-tensorboard_2
+, termcolor
+, typing-extensions
+, wheel
+, wrapt
 # Common deps
 , git, pybind11, which, binutils, glibcLocales, cython, perl
 # Common libraries
@@ -72,7 +88,7 @@ let
 
   tfFeature = x: if x then "1" else "0";
 
-  version = "2.4.2";
+  version = "2.6.0";
   variant = if cudaSupport then "-gpu" else "";
   pname = "tensorflow${variant}";
 
@@ -110,21 +126,18 @@ let
       owner = "tensorflow";
       repo = "tensorflow";
       rev = "v${version}";
-      sha256 = "07a2y05hixch1bjag5pzw3p1m7bdj3bq4gdvmsfk2xraz49b1pi8";
+      sha256 = "sha256:0736mx2b9q8fzyl523h1qlqmjqbngx36c9fmddzavw09az49bhh7";
     };
 
-    patches = [
-      # included from 2.6.0 onwards
-      (fetchpatch {
-        name = "fix-numpy-1.20-notimplementederror.patch";
-        url = "https://github.com/tensorflow/tensorflow/commit/b258941525f496763d4277045b6513c815720e3a.patch";
-        sha256 = "19f9bzrcfsynk11s2hqvscin5c65zf7r6g3nb10jnimw79vafiry";
-      })
-      # Relax too strict Python packages versions dependencies.
-      ./relax-dependencies.patch
-      # Add missing `io_bazel_rules_docker` dependency.
-      ./workspace.patch
-    ];
+    # Relax too strict Python packages versions dependencies.
+    patchPhase = ''
+      sed -i 's/typing_extensions ~= 3.7.4/typing_extensions >= 3.7.4/' tensorflow/tools/pip_package/setup.py
+      sed -i 's/numpy ~= 1.19.2/numpy >= 1.19.2/' tensorflow/tools/pip_package/setup.py
+      sed -i 's/h5py ~= 3.1.0/h5py >= 3.1.0/' tensorflow/tools/pip_package/setup.py
+      sed -i 's/six ~= 1.15.0/six >= 1.15.0/' tensorflow/tools/pip_package/setup.py
+      sed -i 's/wheel ~= 0.35/wheel >= 0.35/' tensorflow/tools/pip_package/setup.py
+      sed -i 's/gast == 0.4.0/gast >= 0.4.0/' tensorflow/tools/pip_package/setup.py
+    '';
 
     # On update, it can be useful to steal the changes from gentoo
     # https://gitweb.gentoo.org/repo/gentoo.git/tree/sci-libs/tensorflow
@@ -206,7 +219,6 @@ let
       "opt_einsum_archive"
       "org_sqlite"
       "pasta"
-      "pcre"
       "png"
       "pybind11"
       "six_archive"
@@ -294,9 +306,9 @@ let
     fetchAttrs = {
       # cudaSupport causes fetch of ncclArchive, resulting in different hashes
       sha256 = if cudaSupport then
-        "10m6qj3kchgxfgb6qh59vc51knm9r9pkng8bf90h00dnggvv8234"
+        "sha256:18kid14smhf01ps9kydjrbjpcc82x3h0lxbhw6dlf7bb5qqq6yph"
       else
-        "04a98yrp09nd0p17k0jbzkgjppxs0yma7m5zkfrwgvr4g0w71v68";
+        "sha256:029pn5n1sp3swdxf8ag5lqw02hrjb24gj6w5m8cdpdp0czyv4nxs";
     };
 
     buildAttrs = {
@@ -373,10 +385,12 @@ in buildPythonPackage {
     google-pasta
     grpcio
     h5py
+    Keras
     keras-preprocessing
     numpy
     opt-einsum
     protobuf
+    python.pkgs.clang_5
     six
     tblib
     tensorflow-estimator_2
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index efeb0be1cf75..1b1ff518f712 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2695,9 +2695,13 @@ in {
 
   flask_wtf = callPackage ../development/python-modules/flask-wtf { };
 
-  flatbuffers = callPackage ../development/python-modules/flatbuffers {
+  flatbuffers_1_12 = callPackage ../development/python-modules/flatbuffers {
+    flatbuffers = pkgs.flatbuffers_1_12;
+  };
+  flatbuffers_2 = callPackage ../development/python-modules/flatbuffers {
     inherit (pkgs) flatbuffers;
   };
+  flatbuffers = flatbuffers_2;
 
   flexmock = callPackage ../development/python-modules/flexmock { };
 
@@ -8694,7 +8698,7 @@ in {
     nccl = pkgs.nccl_cudatoolkit_11;
     inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
     flatbuffers-core = pkgs.flatbuffers;
-    flatbuffers-python = self.flatbuffers;
+    flatbuffers-python = self.flatbuffers_1_12;
     lmdb-core = pkgs.lmdb;
   };
 
