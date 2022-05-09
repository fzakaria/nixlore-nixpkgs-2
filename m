From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] mathematica: use the redist packages from cudaPackages
Date: Mon, 09 May 2022 06:41:59 +0000
Message-ID: <172136.patch.c0c1152e8fb1@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/c0c1152e8fb1e39b29b091dc26082500b0920043
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/default.nix      |  2 +-
 .../science/math/mathematica/generic.nix      | 26 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 73ff3633d1ed..70539a990b40 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -1,7 +1,7 @@
 { callPackage
 , lib
+, cudaPackages
 , cudaSupport ? false
-, cudaPackages ? null
 , lang ? "en"
 , version ? null
 }:
diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
index 361ad582e038..f707b3ace6d1 100644
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ b/pkgs/applications/science/math/mathematica/generic.nix
@@ -2,15 +2,16 @@
 , stdenv
 , addOpenGLRunpath
 , autoPatchelfHook
-, lndir
 , makeWrapper
 , meta
 , name
 , requireFile
 , runCommand
 , src
+, symlinkJoin
 , version
 , alsa-lib
+, cudaPackages
 , cups
 , dbus
 , flite
@@ -40,19 +41,20 @@
 , xkeyboard_config
 , xorg
 , zlib
-, lang ? "en"
 , cudaSupport ? false
-, cudaPackages ? null
+, lang ? "en"
 }:
 
-let cudatoolkit = cudaPackages.cudatoolkit;
-
-    cudaEnv = runCommand "mathematica-cuda" {} ''
-      mkdir -p $out
-      ${lndir}/bin/lndir ${cudatoolkit} $out
-      ${lndir}/bin/lndir ${cudatoolkit.lib} $out
-      ln -s ${addOpenGLRunpath.driverLink}/lib/libcuda.so $out/lib64
-    '';
+let cudaEnv = symlinkJoin {
+      name = "mathematica-cuda-env";
+      paths = with cudaPackages; [
+        cuda_cudart cuda_nvcc libcublas libcufft libcurand libcusparse
+      ];
+      postBuild = ''
+        ln -s ${addOpenGLRunpath.driverLink}/lib/libcuda.so $out/lib
+        ln -s lib $out/lib64
+      '';
+    };
 
 in stdenv.mkDerivation {
   inherit meta name src version;
@@ -107,7 +109,7 @@ in stdenv.mkDerivation {
     libXrender
     libXtst
     libxcb
-  ]) ++ lib.optional cudaSupport cudatoolkit;
+  ]) ++ lib.optional cudaSupport cudaEnv;
 
   wrapProgramFlags = [
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gcc-unwrapped.lib zlib ]}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 063ec27cee66..c9711a2b1aac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32933,7 +32933,6 @@ with pkgs;
   mathematica-cuda = callPackage ../applications/science/math/mathematica {
     inherit callPackage;
     cudaSupport = true;
-    cudaPackages = cudaPackages;
   };
 
   mathematica9 = callPackage ../applications/science/math/mathematica {
