From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: add uccSupport
Date: Sun, 13 Dec 2026 09:29:33 +0000
Message-ID: <601761.patch.773c62e062e7@nixpkgs.nixlore.dev>
In-Reply-To: <601761@nixpkgs.nixlore.dev>
References: <601761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601761/commits/773c62e062e77fa57e7fa1d78f69c72726d3fc5b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an off-by-default option to build c10d's UCC process group
(ProcessGroupUCC, `torch.distributed` backend "ucc") against Nixpkgs' ucc
and ucx.

torch only supports a system UCC: cmake/External/ucc.cmake fails with
USE_SYSTEM_UCC=OFF, and otherwise links ucc::ucc, ucx::ucs and ucx::ucp
from find_package(UCC) and find_package(UCX). UCC is Linux-only, so other
platforms are marked broken:
https://github.com/pytorch/pytorch/blob/v2.15.0/CMakeLists.txt#L478-L483
https://github.com/pytorch/pytorch/blob/v2.15.0/cmake/Dependencies.cmake#L1236-L1244
https://github.com/pytorch/pytorch/blob/v2.15.0/cmake/External/ucc.cmake

ucc and ucx are also propagated to CMake consumers of libtorch through
cxxdev, as mpi is.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/torch/source/default.nix   | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 93d8d5da4502..c6b98d4736b0 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -34,6 +34,10 @@
   withTensorboard ? false,
   MPISupport ? false,
   mpi,
+  # c10d's UCC process group (ProcessGroupUCC)
+  uccSupport ? false,
+  ucc,
+  ucx,
   buildDocs ? false,
   targetPackages,
 
@@ -258,6 +262,8 @@ let
   brokenConditions = attrsets.filterAttrs (_: cond: cond) {
     "CUDA and ROCm are mutually exclusive" = cudaSupport && rocmSupport;
     "CUDA is not targeting Linux" = cudaSupport && !stdenv.hostPlatform.isLinux;
+    "UCC is not available on the host platform" =
+      uccSupport && !lib.meta.availableOn stdenv.hostPlatform ucc;
     "Unsupported CUDA version" =
       cudaSupport
       && !(builtins.elem cudaPackages.cudaMajorVersion [
@@ -584,6 +590,11 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   // lib.optionalAttrs vulkanSupport {
     VULKAN_SDK = shaderc.bin;
   }
+  // lib.optionalAttrs uccSupport {
+    # cmake/External/ucc.cmake only supports a system UCC.
+    USE_UCC = setBool true;
+    USE_SYSTEM_UCC = setBool true;
+  }
   // lib.optionalAttrs rocmSupport {
     AOTRITON_INSTALLED_PREFIX = "${rocmPackages.aotriton}";
     # Don't copy AOTriton to output, load from AOTriton package
@@ -700,6 +711,10 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_26 ]
   ++ lib.optionals tritonSupport [ _tritonEffective ]
   ++ lib.optionals MPISupport [ mpi ]
+  ++ lib.optionals uccSupport [
+    ucc
+    ucx
+  ]
   ++ lib.optionals rocmSupport [
     rocmtoolkit_joined
     rocmPackages.clr # Added separately so setup hook applies
@@ -730,7 +745,13 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   ];
 
   propagatedCxxBuildInputs =
-    [ ] ++ lib.optionals MPISupport [ mpi ] ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
+    [ ]
+    ++ lib.optionals MPISupport [ mpi ]
+    ++ lib.optionals uccSupport [
+      ucc
+      ucx
+    ]
+    ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
 
   # Tests take a long time and may be flaky, so just sanity-check imports
   doCheck = false;
