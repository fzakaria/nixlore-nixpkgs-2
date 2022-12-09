From: "Jason Miller" <jcmiller@pdtpartners.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] update documentation, remove config for static library removal
Date: Fri, 09 Dec 2022 18:44:24 +0000
Message-ID: <205351.patch.5dc02de0f34d@nixpkgs.nixlore.dev>
In-Reply-To: <205351@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351/commits/5dc02de0f34d08e09ae0e7531e2d8470bb8b3339
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/cuda.section.md      | 21 ++++++++++++++-----
 .../libraries/science/math/cudnn/generic.nix  |  5 ++---
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index 573f65b46b89..27bae33bc71c 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -33,10 +33,21 @@ mypkg = let
 in callPackage { inherit cudaPackages; };
 ```
 
-cudaPackages also provides a default set of cudaCapabilites for cards based on the
-CUDA version.  You may provide capabilities to add support or reduce
-binary size through `config` using `cudaCapabilities = [ "6.0" "7.0" ];` and
+The CUDA NVCC compiler requires flags to determine which hardware you
+want to target for in terms of SASS (real hardware) or PTX (JIT kernels).
+
+Nixpkgs tries to target support real architecture defaults based on the
+CUDA toolkit version with PTX support for future hardware.  Experienced
+users may optmize this configuration for a variety of reasons such as
+reducing binary size and compile time, supporting legacy hardware, or
+optimizing for specific hardware.
+
+You may provide capabilities to add support or reduce binary size through
+`config` using `cudaCapabilities = [ "6.0" "7.0" ];` and
 `cudaForwardCompat = true;` if you want PTX support for future hardware.
 
-You may further reduce final size by dropping static library output using
-`cudaRemoveStatic` in `config`.
+Please consult [GPUs supported](https://en.wikipedia.org/wiki/CUDA#GPUs_supported)
+for your specific card(s).
+
+Library maintainers should consult [NVCC Docs](https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/)
+and release notes for their software package.
diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index 09c3c01cbfd4..773d130ba735 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -2,7 +2,6 @@
 , lib
 , zlib
 , useCudatoolkitRunfile ? false
-, config
 , cudaVersion
 , cudaMajorVersion
 , cudatoolkit # if cuda>=11: only used for .cc
@@ -10,14 +9,14 @@
 , autoPatchelfHook
 , autoAddOpenGLRunpathHook
 , fetchurl
-, # The distributed version of CUDNN includes both dynamically linked .so files,
+, # The distributed version of CUDNN includes both dynamically liked .so files,
   # as well as statically linked .a files.  However, CUDNN is quite large
   # (multiple gigabytes), so you can save some space in your nix store by
   # removing the statically linked libraries if you are not using them.
   #
   # Setting this to true removes the statically linked .a files.
   # Setting this to false keeps these statically linked .a files.
-  removeStatic ? config.cudaRemoveStatic or false
+  removeStatic ? false
 }:
 
 { fullVersion
