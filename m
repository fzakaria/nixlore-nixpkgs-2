From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: use a cross-file instead of substituteInPlace
Date: Thu, 28 Jul 2022 03:42:04 +0000
Message-ID: <183191.patch.67256c3b04b4@nixpkgs.nixlore.dev>
In-Reply-To: <183191@nixpkgs.nixlore.dev>
References: <183191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183191/commits/67256c3b04b488506ef0452f4a8d16b4353669ec
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the proper way to specify what binaries find_program should use
---
 pkgs/development/libraries/mesa/default.nix | 24 ++++++++++++---------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index d2c3128004fd..ab38e122e684 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, fetchpatch, buildPackages
+{ stdenv, lib, fetchurl, fetchpatch, buildPackages, writeText
 , meson, pkg-config, ninja
 , intltool, bison, flex, file, python3Packages, wayland-scanner
 , expat, libdrm, xorg, wayland, wayland-protocols, openssl
@@ -81,19 +81,11 @@ self = stdenv.mkDerivation {
   postPatch = ''
     patchShebangs .
 
-    substituteInPlace meson.build --replace \
-      "find_program('pkg-config')" \
-      "find_program('${buildPackages.pkg-config.targetPrefix}pkg-config')"
-
     # The drirc.d directory cannot be installed to $drivers as that would cause a cyclic dependency:
     substituteInPlace src/util/xmlconfig.c --replace \
       'DATADIR "/drirc.d"' '"${placeholder "out"}/share/drirc.d"'
     substituteInPlace src/util/meson.build --replace \
       "get_option('datadir')" "'${placeholder "out"}/share'"
-  '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    substituteInPlace meson.build --replace \
-      "find_program('nm')" \
-      "find_program('${stdenv.cc.targetPrefix}nm')"
   '';
 
   outputs = [ "out" "dev" "drivers" ]
@@ -138,7 +130,19 @@ self = stdenv.mkDerivation {
   ] ++ optionals enableOpenCL [
     "-Dgallium-opencl=icd" # Enable the gallium OpenCL frontend
     "-Dclang-libdir=${llvmPackages.clang-unwrapped.lib}/lib"
-  ];
+  ] ++ lib.optionals (stdenv.cc.bintools.targetPrefix != "") (
+    let
+      crossFile = writeText "cross-file.conf" ''
+        [binaries]
+        objcopy = ${lib.escapeShellArg "${stdenv.cc.bintools.targetPrefix}objcopy"}
+        nm = ${lib.escapeShellArg "${stdenv.cc.bintools.targetPrefix}nm"}
+        pkg-config = ${lib.escapeShellArg "${buildPackages.pkg-config.targetPrefix}pkg-config"}
+      '';
+    in
+    [
+      "--cross-file=${crossFile}"
+    ]
+  );
 
   buildInputs = with xorg; [
     expat llvmPackages.libllvm libglvnd xorgproto
