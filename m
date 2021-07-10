From: "diffumist" <git@diffumist.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: add libdbusmenu support
Date: Sat, 10 Jul 2021 13:02:44 +0000
Message-ID: <129849.patch.4eba89f0333f@nixpkgs.nixlore.dev>
In-Reply-To: <129849@nixpkgs.nixlore.dev>
References: <129849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129849/commits/4eba89f0333ffcf26b8c9d0ecf109ea153dd8f70
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/jetbrains/common.nix | 22 +++++++++++++++++--
 .../editors/jetbrains/default.nix             | 21 +++---------------
 2 files changed, 23 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
index 2e244364dc7e..aa1abdc43803 100644
--- a/pkgs/applications/editors/jetbrains/common.nix
+++ b/pkgs/applications/editors/jetbrains/common.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, makeDesktopItem, makeWrapper, patchelf, writeText
 , coreutils, gnugrep, which, git, unzip, libsecret, libnotify
-, vmopts ? null
+, vmopts ? null, autoPatchelfHook, libdbusmenu, python3
 }:
 
 { name, product, version, src, wmClass, jdk, meta, extraLdPath ? [] }@args:
@@ -36,7 +36,25 @@ with stdenv; lib.makeOverridable mkDerivation rec {
 
   vmoptsFile = optionalString (vmopts != null) (writeText vmoptsName vmopts);
 
-  nativeBuildInputs = [ makeWrapper patchelf unzip ];
+  nativeBuildInputs = [
+    makeWrapper
+    patchelf
+    unzip
+  ] ++ optional (!stdenv.isDarwin) [ autoPatchelfHook ];
+  buildInputs = lib.optional (!stdenv.isDarwin) [
+    libdbusmenu
+    python3
+    stdenv.cc.cc
+  ];
+  dontAutoPatchelf = true;
+  postFixup = lib.optionalString (!stdenv.isDarwin) ''
+    (
+      cd $out/${name}
+      autoPatchelf $PWD/bin
+      wrapProgram $out/bin/* \
+        --set CL_JDK "${jdk}"
+    )
+  '';
 
   postPatch = lib.optionalString (!stdenv.isDarwin) ''
       get_file_size() {
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 4370e9af3eba..6105a8388391 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -1,9 +1,8 @@
 { lib, stdenv, callPackage, fetchurl
-, jdk, cmake, zlib, python3
+, jdk, cmake, zlib
 , dotnet-sdk_5
-, autoPatchelfHook
-, libdbusmenu
 , vmopts ? null
+, python3
 }:
 
 with lib;
@@ -27,26 +26,12 @@ let
         platforms = platforms.linux;
       };
     }).overrideAttrs (attrs: {
-      nativeBuildInputs = (attrs.nativeBuildInputs or []) ++ optionals (stdenv.isLinux) [
-        autoPatchelfHook
-      ];
-      buildInputs = (attrs.buildInputs or []) ++ optionals (stdenv.isLinux) [
-        python3
-        stdenv.cc.cc
-        libdbusmenu
-      ];
-      dontAutoPatchelf = true;
       postFixup = (attrs.postFixup or "") + optionalString (stdenv.isLinux) ''
         (
-          cd $out/clion-${version}
+          cd $out/${name}
           # bundled cmake does not find libc
           rm -rf bin/cmake/linux
           ln -s ${cmake} bin/cmake/linux
-
-          autoPatchelf $PWD/bin
-
-          wrapProgram $out/bin/clion \
-            --set CL_JDK "${jdk}"
         )
       '';
     });
