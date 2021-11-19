From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: move LLVM for OpenCL to depsHostHost
Date: Fri, 19 Nov 2021 06:22:03 +0000
Message-ID: <146583.patch.f80b12804b55@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583/commits/f80b12804b55cfd28efdd935bd108e9576e62e30
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa use LLVM for OpenCL, which is both running on and targeting
hostPlatform, thus depsHostHost.

Consider nix-shell with crossSystem for cross platform development,
and have some GUI nativeBuildInputs using mesa. These programs are
expected to run on buildPlatform, and shouldn't depend on crossSystem,
which is buildPackages.mesa's targetPlatform.
---
 pkgs/development/libraries/mesa/default.nix | 32 +++++++++++++++++++--
 pkgs/top-level/all-packages.nix             |  1 -
 2 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index ea290ed03317..1efc55ace48e 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -2,7 +2,7 @@
 , meson, pkg-config, ninja
 , intltool, bison, flex, file, python3Packages, wayland-scanner
 , expat, libdrm, xorg, wayland, wayland-protocols, openssl
-, llvmPackages, libffi, libomxil-bellagio, libva-minimal
+, llvmPackages_latest, libffi, libomxil-bellagio, libva-minimal
 , libelf, libvdpau
 , libglvnd, libunwind
 , vulkan-loader, glslang
@@ -23,6 +23,8 @@
 , rustc
 , rust-bindgen
 , spirv-llvm-translator_14
+, pkgsHostHost
+, pkgsCross
 }:
 
 /** Packaging design:
@@ -46,6 +48,10 @@ let
 
   withLibdrm = lib.meta.availableOn stdenv.hostPlatform libdrm;
 
+  # We cannot set this in `callPackage` arguments of `all-packages.nix`.
+  # Or LLVM packages will not be spliced.
+  llvmPackages = pkgsHostHost.llvmPackages_latest;
+
   rust-bindgen' = rust-bindgen.override {
     rust-bindgen-unwrapped = rust-bindgen.unwrapped.override {
       clang = llvmPackages.clang;
@@ -148,13 +154,22 @@ self = stdenv.mkDerivation {
   ] ++ lib.optionals (elem "wayland" eglPlatforms) [ wayland wayland-protocols ]
     ++ lib.optionals stdenv.isLinux [ libomxil-bellagio libva-minimal ]
     ++ lib.optionals stdenv.isDarwin [ libunwind ]
-    ++ lib.optionals enableOpenCL [ libclc llvmPackages.clang llvmPackages.clang-unwrapped rustc rust-bindgen' spirv-llvm-translator_14 ]
     ++ lib.optional withValgrind valgrind-light
     # Mesa will not build zink when gallium-drivers=auto
     ++ lib.optional (elem "zink" galliumDrivers) vulkan-loader;
 
   depsBuildBuild = [ pkg-config ];
 
+  # For OpenCL, clang is both run and targeting hostPlatform, thus goes depsHostHost.
+  depsHostHost = lib.optionals enableOpenCL [
+    libclc
+    llvmPackages.clang
+    llvmPackages.clang-unwrapped
+    rustc
+    rust-bindgen'
+    spirv-llvm-translator_14
+  ];
+
   nativeBuildInputs = [
     meson pkg-config ninja
     intltool bison flex file
@@ -271,6 +286,19 @@ self = stdenv.mkDerivation {
         '';
         disallowedRequisites = [ llvmPackages.llvm self.drivers ];
       };
+    } // lib.optionalAttrs (stdenv.isLinux && stdenv.isx86_64) {
+      doesNotRelyOnTargetPlatform = stdenv.mkDerivation {
+        name = "mesa-does-not-rely-on-target-platform";
+        # Is there any better way to reference cross-compiled `self`?
+        ok = pkgsCross.aarch64-multiplatform.buildPackages.mesa == self;
+        buildCommand = ''
+          if ! (( $ok )); then
+            echo 'Must not depends on target platform'
+            exit 1
+          fi
+          touch $out
+        '';
+      };
     };
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4141a3096e44..9c400b714c5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21808,7 +21808,6 @@ with pkgs;
   libGLU = mesa_glu;
 
   mesa = callPackage ../development/libraries/mesa {
-    llvmPackages = llvmPackages_latest;
     inherit (darwin.apple_sdk.frameworks) OpenGL;
     inherit (darwin.apple_sdk.libs) Xplugin;
   };
