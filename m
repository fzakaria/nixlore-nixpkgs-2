From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tensorflow: Fix numpy==1.20 support
Date: Mon, 12 Jul 2021 14:57:58 +0000
Message-ID: <130022.patch.fe76d162e2ab@nixpkgs.nixlore.dev>
In-Reply-To: <130022@nixpkgs.nixlore.dev>
References: <130022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130022/commits/fe76d162e2abcca9755ac5facd2435f41974aaf5
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/default.nix     |  6 ++++--
 .../tensorflow/support-numpy-1.20.patch       | 21 +++++++++++++++++++
 2 files changed, 25 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/tensorflow/support-numpy-1.20.patch

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 522fd7301271..2db466eaedfc 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -118,6 +118,8 @@ let
       ./relax-dependencies.patch
       # Add missing `io_bazel_rules_docker` dependency.
       ./workspace.patch
+      # Issue: https://github.com/NixOS/nixpkgs/issues/128829
+      ./support-numpy-1.20.patch
     ];
 
     # On update, it can be useful to steal the changes from gentoo
@@ -333,9 +335,9 @@ let
 
     meta = with lib; {
       description = "Computation using data flow graphs for scalable machine learning";
-      homepage = "http://tensorflow.org";
+      homepage = "https://tensorflow.org";
       license = licenses.asl20;
-      maintainers = with maintainers; [ jyp abbradar ];
+      maintainers = with maintainers; [ jyp abbradar bergkvist ];
       platforms = with platforms; linux ++ darwin;
       broken = !(xlaSupport -> cudaSupport);
     };
diff --git a/pkgs/development/python-modules/tensorflow/support-numpy-1.20.patch b/pkgs/development/python-modules/tensorflow/support-numpy-1.20.patch
new file mode 100644
index 000000000000..e6fa81bcca2c
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow/support-numpy-1.20.patch
@@ -0,0 +1,21 @@
+diff --git a/tensorflow/python/ops/array_ops.py b/tensorflow/python/ops/array_ops.py
+index 64283ac99b0..fe5d7f20acb 100644
+--- a/tensorflow/python/ops/array_ops.py
++++ b/tensorflow/python/ops/array_ops.py
+@@ -36,6 +36,7 @@ from tensorflow.python.framework import tensor_util
+ from tensorflow.python.framework.constant_op import constant
+ from tensorflow.python.ops import gen_array_ops
+ from tensorflow.python.ops import gen_math_ops
++from tensorflow.python.ops import math_ops
+ # go/tf-wildcard-import
+ # pylint: disable=wildcard-import
+ from tensorflow.python.ops.gen_array_ops import *
+@@ -2897,7 +2898,7 @@ def matrix_set_diag(
+ 
+ def _constant_if_small(value, shape, dtype, name):
+   try:
+-    if np.prod(shape) < 1000:
++    if math_ops.reduce_prod(shape) < 1000:
+       return constant(value, shape=shape, dtype=dtype, name=name)
+   except (NotImplementedError, TypeError):
+     # Happens when shape is a Tensor, list with Tensor elements, etc.
