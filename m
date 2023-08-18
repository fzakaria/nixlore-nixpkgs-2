From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.lightgbm: enable cuda support
Date: Fri, 18 Aug 2023 09:23:42 +0000
Message-ID: <249919.patch.64a09695de5d@nixpkgs.nixlore.dev>
In-Reply-To: <249919@nixpkgs.nixlore.dev>
References: <249919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249919/commits/64a09695de5d4d517b1cd3eefc1685cd85a34427
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lightgbm/default.nix       | 32 +++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index d5d378d38d2f..a027a5007313 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -1,4 +1,5 @@
 { lib
+, config
 , stdenv
 , buildPythonPackage
 , fetchPypi
@@ -17,8 +18,29 @@
 , ocl-icd
 , opencl-headers
 , boost
-, gpuSupport ? stdenv.isLinux
+, gpuSupport ? stdenv.isLinux && !cudaSupport
+, cudaSupport ? config.cudaSupport or false
+, cudaPackages ? { }
+, symlinkJoin
 }:
+let
+  cuda-common-redist = with cudaPackages; [
+    cuda_cudart
+  ];
+  cuda-native-redist = symlinkJoin {
+    name = "cuda-native-redist-${cudaPackages.cudaVersion}";
+    paths = with cudaPackages; [
+      cuda_nvcc
+    ] ++ cuda-common-redist;
+  };
+  cuda-redist = symlinkJoin {
+    name = "cuda-redist-${cudaPackages.cudaVersion}";
+    paths = cuda-common-redist;
+  };
+in
+
+assert gpuSupport -> !cudaSupport;
+assert cudaSupport -> !gpuSupport;
 
 buildPythonPackage rec {
   pname = "lightgbm";
@@ -38,6 +60,8 @@ buildPythonPackage rec {
     pathspec
     pyproject-metadata
     scikit-build-core
+  ] ++ lib.optionals cudaSupport [
+    cuda-native-redist
   ];
 
   dontUseCmakeConfigure = true;
@@ -48,7 +72,9 @@ buildPythonPackage rec {
     boost
     ocl-icd
     opencl-headers
-  ]);
+  ]) ++ lib.optionals cudaSupport [
+    cuda-redist
+  ];
 
   propagatedBuildInputs = [
     numpy
@@ -57,6 +83,8 @@ buildPythonPackage rec {
 
   pipBuildFlags = lib.optionals gpuSupport [
     "--config-settings=cmake.define.USE_GPU=ON"
+  ] ++ lib.optionals cudaSupport [
+    "--config-settings=cmake.define.USE_CUDA=ON"
   ];
 
   passthru.optional-dependencies = {
