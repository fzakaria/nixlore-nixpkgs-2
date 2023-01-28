From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.tensorflow-io: set cuda flags
Date: Sat, 28 Jan 2023 19:40:50 +0000
Message-ID: <213214.patch.9cde88eafa4f@nixpkgs.nixlore.dev>
In-Reply-To: <213214@nixpkgs.nixlore.dev>
References: <213214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213214/commits/9cde88eafa4f2e78cdd6cccc2ef8c6c1b562a059
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New error: TF_HEADER_DIR
---
 .../python-modules/tensorflow-io/default.nix  | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow-io/default.nix b/pkgs/development/python-modules/tensorflow-io/default.nix
index a4e4d2049b2b..813ff26cdd67 100644
--- a/pkgs/development/python-modules/tensorflow-io/default.nix
+++ b/pkgs/development/python-modules/tensorflow-io/default.nix
@@ -1,4 +1,6 @@
 { lib
+, config
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , buildBazelPackage
@@ -7,11 +9,39 @@
 , absl-py
 , setuptools
 , wheel
+, numpy
+, binutils
+, cudaPackages
+, symlinkJoin
+, cudaSupport ? config.cudaSupport or false
 }:
 
 let
   pname = "tensorflow-io";
   version = "0.30.0";
+
+  inherit (cudaPackages) cudatoolkit cudnn nccl cudaFlags;
+
+  cudatoolkit_joined = symlinkJoin {
+    name = "${cudatoolkit.name}-merged";
+    paths = [
+      cudatoolkit.lib
+      cudatoolkit.out
+    ] ++ lib.optionals (lib.versionOlder cudatoolkit.version "11") [
+      # for some reason some of the required libs are in the targets/x86_64-linux
+      # directory; not sure why but this works around it
+      "${cudatoolkit}/targets/${stdenv.system}"
+    ];
+  };
+
+  cudatoolkit_cc_joined = symlinkJoin {
+    name = "${cudatoolkit.cc.name}-merged";
+    paths = [
+      cudatoolkit.cc
+      binutils.bintools # for ar, dwp, nm, objcopy, objdump, strip
+    ];
+  };
+
   bazel-wheel = buildBazelPackage {
     name = "${pname}-${version}-py2.py3-none-any.whl";
     src = fetchFromGitHub {
@@ -72,11 +102,28 @@ let
       wheel
       absl-py
     ];
+    propagatedBuildInputs = [
+      numpy
+    ];
     bazel = bazel_5;
 
     # why does it not take a list?
     bazelTarget = "//tensorflow_io/... //tensorflow_io_gcs_filesystem/...";
 
+    TF_NEED_CUDA = cudaSupport;
+    CUDA_TOOLKIT_PATH = lib.optionalString cudaSupport "${cudatoolkit_joined}";
+    CUDNN_INSTALL_PATH = lib.optionalString cudaSupport "${cudnn}";
+    TF_CUDA_PATHS = lib.optionalString cudaSupport "${cudatoolkit_joined},${cudnn},${nccl}";
+    TF_CUDA_VERSION = lib.optionalString cudaSupport "${lib.versions.majorMinor cudatoolkit.version}";
+    TF_CUDNN_VERSION = lib.optionalString cudaSupport "${lib.versions.major cudnn.version}";
+    TF_CUDA_COMPUTE_CAPABILITIES = lib.optionalString cudaSupport "${cudaFlags.cudaRealCapabilitiesCommaString}";
+
+    bazelFlags = [
+      # File "/build/output/external/org_tensorflow/third_party/gpus/cuda_configure.bzl", line 1444, column 40, in <toplevel>
+      # remote_cuda_configure = repository_rule(
+      "--experimental_repo_remote_exec"
+    ];
+
     fetchAttrs = {
       sha256 = "";
     };
