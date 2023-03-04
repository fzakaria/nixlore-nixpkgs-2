From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mesa: spin libgbm into a separate output
Date: Sat, 04 Mar 2023 17:37:05 +0000
Message-ID: <219534.patch.70beef88a5be@nixpkgs.nixlore.dev>
In-Reply-To: <219534@nixpkgs.nixlore.dev>
References: <219534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219534/commits/70beef88a5be2e21cfa9c2cf10f5f28618b3c110
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgbm is depended upon by many packages, including chromium. Whenever we bump
mesa, those packages need to be rebuilt. By making it a separate attribute, we
can keep libgbm on an older patch version and bump it in staging while bumping
mesa itself immediately.

See https://github.com/NixOS/nixpkgs/issues/218232 for more information
---
 pkgs/development/libraries/mesa/generic.nix | 11 ++++++++---
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/mesa/generic.nix b/pkgs/development/libraries/mesa/generic.nix
index c5da43b0230c..2870e24cd6ef 100644
--- a/pkgs/development/libraries/mesa/generic.nix
+++ b/pkgs/development/libraries/mesa/generic.nix
@@ -148,7 +148,7 @@ self = stdenv.mkDerivation {
       "get_option('datadir')" "'${placeholder "out"}/share'"
   '';
 
-  outputs = [ "out" "dev" "drivers" ]
+  outputs = [ "out" "dev" "drivers" "libgbm" ]
     ++ lib.optional enableOSMesa "osmesa"
     ++ lib.optional stdenv.isLinux "driversdev"
     ++ lib.optional enableOpenCL "opencl"
@@ -192,7 +192,7 @@ self = stdenv.mkDerivation {
     "-Dmicrosoft-clc=disabled" # Only relevant on Windows (OpenCL 1.2 API on top of D3D12)
 
     # To enable non-mesa gbm backends to be found (e.g. Nvidia)
-    "-Dgbm-backends-path=${libglvnd.driverLink}/lib/gbm:${placeholder "out"}/lib/gbm"
+    "-Dgbm-backends-path=${libglvnd.driverLink}/lib/gbm:${placeholder "libgbm"}/lib/gbm"
   ] ++ lib.optionals stdenv.isLinux [
     "-Dglvnd=true"
 
@@ -242,7 +242,7 @@ self = stdenv.mkDerivation {
 
   postInstall = ''
     # Some installs don't have any drivers so this directory is never created.
-    mkdir -p $drivers $osmesa
+    mkdir -p $drivers $osmesa $libgbm
   '' + lib.optionalString stdenv.isLinux ''
     mkdir -p $drivers/lib
 
@@ -323,6 +323,11 @@ self = stdenv.mkDerivation {
         patchelf --set-rpath "$(patchelf --print-rpath $lib):$drivers/lib" "$lib"
       fi
     done
+
+    # Move all libgbm-related stuff to another output
+    moveToOutput 'include/gbm.h' $libgbm
+    moveToOutput 'lib/pkgconfig/gbm.pc' $libgbm
+    moveToOutput 'lib/libgbm*' $libgbm
   '';
 
   env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isDarwin [ "-fno-common" ] ++ lib.optionals enableOpenCL [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9c8b6da95aa..1c5fbd815422 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22255,6 +22255,8 @@ with pkgs;
   mesa_22 = mesa_22_3_6;
   # Bump this when the next major version is reasonably stable
   mesa = mesa_22;
+  # Only bump this on staging, lots of packages depend on it
+  libgbm = mesa_22_3_5.libgbm;
 
   mesa_glu =  callPackage ../development/libraries/mesa-glu {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
