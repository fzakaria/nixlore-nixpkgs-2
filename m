From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Sun, 12 Mar 2023 13:20:07 +0000
Message-ID: <218143.c1465198023@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1465198023
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected glib (bad 2.75.3, good 2.74.6) against nixos-unstable + girara bump with the patch below. Looks like it is slice allocator like with gegl, opened upstream issue https://git.pwmt.org/pwmt/girara/-/issues/17

Patch enabling bisection with minimal rebuilds
```patch
--- a/pkgs/applications/misc/girara/default.nix
+++ b/pkgs/applications/misc/girara/default.nix
@@ -13,8 +13,27 @@
 , libiconv
 , json-glib
 , libintl
+, nix-gitignore
+, writeText
+, replaceDependency
 }:
 
+let
+  root = /home/jtojnar/Projects/glib;
+  glibPkgDir = builtins.dirOf glib.meta.position;
+  glib' = ((glib.overrideAttrs (attrs: {
+    # Clean source directory, keeping subprojects
+    src = nix-gitignore.gitignoreFilterSourcePure (_: _: true) [".git" (writeText ".gitignore" (builtins.replaceStrings ["/subprojects/*/"] [""] (builtins.readFile (root + "/.gitignore"))))] root;
+    # Undo patches that would collide.
+    mesonFlags = (builtins.filter (flag: !lib.hasPrefix "-Ddevbindir" flag) attrs.mesonFlags);
+    patches = builtins.filter (patch: patch != /${glibPkgDir}/elementary-terminal-support.patch && patch != /${glibPkgDir}/gnome-console-support.patch && patch != /${glibPkgDir}/split-dev-programs.patch) attrs.patches;
+    postPatch = attrs.postPatch + "\npatchShebangs tools/gen-visibility-macros.py";
+    postInstall = builtins.replaceStrings ["substituteInPlace \"$dev/bin/gdbus-codegen\"" "sed -i \"$dev/bin/glib-gettextize" "moveToOutput \"share/glib-2.0\" \"$dev\"" ] [ "# " "# " "# " ] attrs.postInstall;
+  })).override { buildDocs = false; });
+  replaceDependencies = drv: replaceList: builtins.foldl' (acc: deps: replaceDependency (deps // { drv = acc; })) (lib.getDev drv) replaceList;
+  substGlib = builtins.map (drv: if drv == null then null else if drv == glib then glib' else replaceDependencies drv [ { oldDependency = glib.dev; newDependency = glib'.dev; } { oldDependency = glib.out; newDependency = glib'.out; } ]);
+in
+
 stdenv.mkDerivation rec {
   pname = "girara";
   version = "0.3.9";
@@ -26,7 +45,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-DoqYykR/N17BHQ90GoLvAYluQ3odWPwUGRTacN6BiWU=";
   };
 
-  nativeBuildInputs = [
+  nativeBuildInputs = substGlib [
     meson
     ninja
     pkg-config
@@ -35,13 +54,13 @@ stdenv.mkDerivation rec {
     dbus
   ];
 
-  buildInputs = [
+  buildInputs = substGlib [
     libintl
     libiconv
     json-glib
   ];
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = substGlib [
     glib
     gtk
   ];
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -20,6 +20,7 @@
 , darwin
 , makeHardcodeGsettingsPatch
 , testers
+  ,buildDocs? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isStatic
 }:
 
 assert stdenv.isLinux -> util-linuxMinimal != null;
@@ -51,7 +52,6 @@ let
     ln -sr -t "''${!outputInclude}/include/" "''${!outputInclude}"/lib/*/include/* 2>/dev/null || true
   '';
 
-  buildDocs = stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isStatic;
 in
 
 stdenv.mkDerivation (finalAttrs: {
```
