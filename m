From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangohud: enable tests
Date: Sun, 23 Apr 2023 17:18:42 +0000
Message-ID: <227840.patch.d5355161f566@nixpkgs.nixlore.dev>
In-Reply-To: <227840@nixpkgs.nixlore.dev>
References: <227840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227840/commits/d5355161f566b1fecfb3c79bb134ec78ac42d999
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mangohud/default.nix | 30 ++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index af2619f9d18f..5b6e5e8e76de 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, fetchFromGitLab
 , fetchFromGitHub
 , fetchurl
 , substituteAll
@@ -13,6 +14,7 @@
 , hwdata
 , mangohud32
 , addOpenGLRunpath
+, appstream
 , glslang
 , mako
 , meson
@@ -32,6 +34,17 @@
 }:
 
 let
+  # Derived from subprojects/cmocka.wrap
+  cmocka = rec {
+    version = "1.81";
+    src = fetchFromGitLab {
+      owner = "cmocka";
+      repo = "cmocka";
+      rev = "59dc0013f9f29fcf212fe4911c78e734263ce24c";
+      hash = "sha256-IbAZOC0Q60PrKlKVWsgg/PFDV0PLb/yy+Iz/4Iziny0=";
+    };
+  };
+
   # Derived from subprojects/imgui.wrap
   imgui = rec {
     version = "1.81";
@@ -79,6 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
   # Unpack subproject sources
   postUnpack = ''(
     cd "$sourceRoot/subprojects"
+    ${lib.optionalString finalAttrs.doCheck ''
+      cp -R --no-preserve=mode,ownership ${cmocka.src} cmocka
+    ''}
     cp -R --no-preserve=mode,ownership ${imgui.src} imgui-${imgui.version}
     cp -R --no-preserve=mode,ownership ${vulkan-headers.src} Vulkan-Headers-${vulkan-headers.version}
   )'';
@@ -127,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dwith_wayland=enabled"
     "-Duse_system_spdlog=enabled"
-    "-Dtests=disabled" # Tests require AMD GPU
+    "-Dtests=${if finalAttrs.doCheck then "enabled" else "disabled"}"
   ] ++ lib.optionals gamescopeSupport [
     "-Dmangoapp=true"
     "-Dmangoapp_layer=true"
@@ -160,6 +176,12 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrandr
   ];
 
+  doCheck = true;
+
+  nativeCheckInputs = [
+    appstream
+  ];
+
   # Support 32bit Vulkan applications by linking in 32bit Vulkan layers
   # This is needed for the same reason the 32bit preload workaround is needed.
   postInstall = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
@@ -172,12 +194,16 @@ stdenv.mkDerivation (finalAttrs: {
     ''}
   '';
 
-  # Add OpenGL driver path to RUNPATH to support NVIDIA cards
   postFixup = ''
+    # Add OpenGL driver path to RUNPATH to support NVIDIA cards
     addOpenGLRunpath "$out/lib/mangohud/libMangoHud.so"
     ${lib.optionalString gamescopeSupport ''
       addOpenGLRunpath "$out/bin/mangoapp"
     ''}
+    ${lib.optionalString finalAttrs.doCheck ''
+      # libcmocka.so is only used for tests
+      rm "$out/lib/libcmocka.so"
+    ''}
   '';
 
   passthru.updateScript = nix-update-script { };
