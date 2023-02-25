From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] cudaPackages.nccl: respect cudaCapabilities
Date: Sat, 25 Feb 2023 14:54:08 +0000
Message-ID: <218265.patch.79397957e876@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265/commits/79397957e876ef7fe6eccbcb58d23fb5c58f121c
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/nccl/default.nix   | 28 ++++++++++---------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
index df76cda96b1d..c047961c6c00 100644
--- a/pkgs/development/libraries/science/math/nccl/default.nix
+++ b/pkgs/development/libraries/science/math/nccl/default.nix
@@ -1,8 +1,18 @@
-{ lib, stdenv, fetchFromGitHub, which, cudaPackages, addOpenGLRunpath }:
+{ lib
+, backendStdenv
+, fetchFromGitHub
+, which
+, cudaPackages ? { }
+, addOpenGLRunpath
+}:
 
 with cudaPackages;
 
-stdenv.mkDerivation rec {
+let
+  # Output looks like "-gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_86,code=compute_86"
+  gencode = lib.concatStringsSep " " cudaFlags.cudaGencode;
+in
+backendStdenv.mkDerivation rec {
   name = "nccl-${version}-cuda-${cudaPackages.cudaMajorVersion}";
   version = "2.16.5-1";
 
@@ -27,17 +37,9 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     patchShebangs src/collectives/device/gen_rules.sh
-  ''
-  # We need NVCC to use a compatible backend compiler (we maintain a link to
-  # that in `cudatoolkit.cc`). We ship NVCC with a setup-hook that *prepends*
-  # the correct -ccbin to nvcc flags. NCCL's Makefile, however, appends another
-  # -ccbin, which points at the host platform's compiler, coming from the
-  # `stdenv`. Confer
-  # https://github.com/NVIDIA/nccl/blob/f3d51667838f7542df8ea32ea4e144d812b3ed7c/makefiles/common.mk#L65
-  # Since NVCC will use the last -ccbin on the command-line, we append the correct path again.
-  # We hope it's a temporary solution
-  + ''
-    export NVCC_APPEND_FLAGS+=' --compiler-bindir=${cudatoolkit.cc}/bin'
+    makeFlagsArray+=(
+      "NVCC_GENCODE=${gencode}"
+    )
   '';
 
   makeFlags = [
