From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] electron: add passthru.exec & remove bin/electron symlink on darwin
Date: Wed, 03 Aug 2022 20:24:13 +0000
Message-ID: <185050.patch.dcb8a8244349@nixpkgs.nixlore.dev>
In-Reply-To: <185050@nixpkgs.nixlore.dev>
References: <185050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185050/commits/dcb8a8244349e10c29c29501584356733c24016d
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symlink on Darwin is misleading, if you try to run electron
through a symlink instead of the MacOS app, it will fail with:

```
GPU process isn't usable. Goodbye.
```

This change replaces the symlink with a passthru attribute that can be
used by packages depending on electron.
---
 pkgs/development/tools/electron/generic.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/generic.nix b/pkgs/development/tools/electron/generic.nix
index 6091fa902c77..7b3c326beb7f 100644
--- a/pkgs/development/tools/electron/generic.nix
+++ b/pkgs/development/tools/electron/generic.nix
@@ -72,7 +72,7 @@ let
     ++ optionals (versionAtLeast version "17.0.0") [ libglvnd ]
   );
 
-  linux = {
+  linux = finalAttrs: {
     buildInputs = [ glib gtk3 ];
 
     nativeBuildInputs = [
@@ -101,21 +101,23 @@ let
 
       wrapProgram $out/lib/electron/electron "''${gappsWrapperArgs[@]}"
     '';
+
+    passthru.exec = "${finalAttrs.finalPackage}/bin/electron";
   };
 
-  darwin = {
+  darwin = finalAttrs: {
     nativeBuildInputs = [ unzip ];
 
     buildCommand = ''
       mkdir -p $out/Applications
       unzip $src
       mv Electron.app $out/Applications
-      mkdir -p $out/bin
-      ln -s $out/Applications/Electron.app/Contents/MacOS/Electron $out/bin/electron
     '';
+
+    passthru.exec = "${finalAttrs.finalPackage}/Applications/Electron.app/Contents/MacOS/Electron";
   };
 in
-  stdenv.mkDerivation (
+  stdenv.mkDerivation (finalAttrs: (
     (common stdenv.hostPlatform) //
-    (if stdenv.isDarwin then darwin else linux)
-  )
+    (if stdenv.isDarwin then darwin else linux) finalAttrs
+  ))
