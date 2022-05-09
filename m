From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] mathematica: add support for CUDALink
Date: Mon, 09 May 2022 06:41:51 +0000
Message-ID: <172136.patch.24002bd2939c@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/24002bd2939c4e0b29f2215d3515cec1e4b0466f
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/default.nix      | 25 ++++++++++++++++---
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index d24cff9e86ce..1c2a4e67abae 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -1,9 +1,12 @@
-{ lib
+{ config
+, lib
 , stdenv
+, addOpenGLRunpath
 , autoPatchelfHook
-, buildEnv
+, lndir
 , makeWrapper
 , requireFile
+, runCommand
 , alsa-lib
 , cups
 , dbus
@@ -35,19 +38,29 @@
 , xorg
 , zlib
 , lang ? "en"
+, cudaSupport ? config.cudaSupport or false
+, cudatoolkit ? null
 }:
 
 let
   l10n = import ./l10ns.nix {
     inherit lib requireFile lang;
   };
+
+  cudaEnv = runCommand "mathematica-cuda" {} ''
+    mkdir -p $out
+    ${lndir}/bin/lndir ${cudatoolkit} $out
+    ${lndir}/bin/lndir ${cudatoolkit.lib} $out
+    ln -s ${addOpenGLRunpath.driverLink}/lib/libcuda.so $out/lib64
+  '';
+
 in stdenv.mkDerivation {
   inherit (l10n) version name src;
 
   nativeBuildInputs = [
     autoPatchelfHook
     makeWrapper
-  ];
+  ] ++ lib.optional cudaSupport addOpenGLRunpath;
 
   buildInputs = [
     alsa-lib
@@ -94,7 +107,7 @@ in stdenv.mkDerivation {
     libXrender
     libXtst
     libxcb
-  ]);
+  ]) ++ lib.optional cudaSupport cudatoolkit;
 
   wrapProgramFlags = [
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gcc-unwrapped.lib zlib ]}"
@@ -103,6 +116,10 @@ in stdenv.mkDerivation {
     "--set USE_WOLFRAM_LD_LIBRARY_PATH 1"
     # Fix xkeyboard config path for Qt
     "--set QT_XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb"
+  ] ++ lib.optionals cudaSupport [
+    "--set CUDA_PATH ${cudaEnv}"
+    "--set NVIDIA_DRIVER_LIBRARY_PATH ${addOpenGLRunpath.driverLink}/lib/libnvidia-tls.so"
+    "--set CUDA_LIBRARY_PATH ${addOpenGLRunpath.driverLink}/lib/libcuda.so"
   ];
 
   unpackPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3118b5a6822..2fe96f0322bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32927,6 +32927,10 @@ with pkgs;
   clmagma = callPackage ../development/libraries/science/math/clmagma { };
 
   mathematica = callPackage ../applications/science/math/mathematica { };
+  mathematica-cuda = callPackage ../applications/science/math/mathematica {
+    cudaSupport = true;
+    cudatoolkit = cudatoolkit;
+  };
   mathematica9 = callPackage ../applications/science/math/mathematica/9.nix { };
   mathematica10 = callPackage ../applications/science/math/mathematica/10.nix { };
   mathematica11 = callPackage ../applications/science/math/mathematica/11.nix { };
