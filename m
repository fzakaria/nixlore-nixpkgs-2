From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Sat, 04 Mar 2023 17:49:34 +0000
Message-ID: <218143.c1454819862@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1454819862
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like GLib 2.75.4 bump might have broken gjs: `GFileInfo created without etag::value`

**Edit:** Bisected to https://gitlab.gnome.org/GNOME/glib/-/commit/ed8e86a7d41a0900d8fa57edc64264d04cf8135b, opened https://gitlab.gnome.org/GNOME/gjs/-/issues/530.

Patch to enable bisecting GLib without too many GJS rebuilds
```patch
--- a/pkgs/development/libraries/gjs/default.nix
+++ b/pkgs/development/libraries/gjs/default.nix
@@ -23,11 +23,17 @@
 , which
 , xvfb-run
 , nixosTests
+, replaceDependency
 }:
 
 let
+  glib' = ((glib.overrideAttrs (attrs: { src = /home/jtojnar/Projects/glib; })).override { buildDocs = false; });
+
+  replaceDependencies = drv: replaceList: builtins.foldl' (acc: deps: replaceDependency (deps // { drv = acc; })) (lib.getDev drv) replaceList;
+  substGlib = builtins.map (drv: if drv == glib then glib' else replaceDependencies drv [ { oldDependency = glib.dev; newDependency = glib'.dev; } { oldDependency = glib.out; newDependency = glib'.out; } ]);
+
   testDeps = [
-    gtk3 atk pango.out gdk-pixbuf harfbuzz
+    (gtk3.override {inherit glib; }) (atk.override {inherit glib; }) (pango.override {inherit glib; }).out (gdk-pixbuf.override {inherit glib; }) (harfbuzz.override {inherit glib; })
   ];
 in stdenv.mkDerivation rec {
   pname = "gjs";
@@ -48,7 +54,7 @@ in stdenv.mkDerivation rec {
     ./installed-tests-path.patch
   ];
 
-  nativeBuildInputs = [
+  nativeBuildInputs = substGlib [
     meson
     ninja
     pkg-config
@@ -61,18 +67,18 @@ in stdenv.mkDerivation rec {
     mesonEmulatorHook
   ];
 
-  buildInputs = [
+  buildInputs = substGlib [
     cairo
     readline
     libsysprof-capture
     spidermonkey_102
   ];
 
-  nativeCheckInputs = [
+  nativeCheckInputs = substGlib ([
     xvfb-run
-  ] ++ testDeps;
+  ] ++ testDeps);
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = substGlib [
     glib
   ];
 
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -20,6 +20,7 @@
 , darwin
 , makeHardcodeGsettingsPatch
 , testers
+, buildDocs ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isStatic
 }:
 
 assert stdenv.isLinux -> util-linuxMinimal != null;
@@ -51,7 +52,6 @@ let
     ln -sr -t "''${!outputInclude}/include/" "''${!outputInclude}"/lib/*/include/* 2>/dev/null || true
   '';
 
-  buildDocs = stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isStatic;
 in
 
 stdenv.mkDerivation (finalAttrs: {
```
