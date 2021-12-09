From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] pkgs/games: remove unused bindings
Date: Thu, 09 Dec 2021 17:46:58 +0000
Message-ID: <149892.patch.e046679b87f8@nixpkgs.nixlore.dev>
In-Reply-To: <149892@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892/commits/e046679b87f8870c73428a314576ca2462d98ac8
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/iortcw/default.nix             | 2 +-
 pkgs/games/mindustry/default.nix          | 2 +-
 pkgs/games/openmw/default.nix             | 2 +-
 pkgs/games/openttd/jgrpp.nix              | 2 +-
 pkgs/games/runescape-launcher/default.nix | 4 ++--
 pkgs/games/steam/default.nix              | 4 ++--
 pkgs/games/steam/fhsenv.nix               | 4 ++--
 pkgs/games/unvanquished/default.nix       | 2 +-
 8 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/games/iortcw/default.nix b/pkgs/games/iortcw/default.nix
index 8af3dfe31f68..70d43fabffcb 100644
--- a/pkgs/games/iortcw/default.nix
+++ b/pkgs/games/iortcw/default.nix
@@ -2,7 +2,7 @@
 
 let
   sp = callPackage ./sp.nix {};
-  mp = sp.overrideAttrs (oldAttrs: rec {
+  mp = sp.overrideAttrs (_oldAttrs: rec {
     sourceRoot = "source/MP";
   });
 in buildEnv {
diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
index 82df3710c577..d6ab30fcb769 100644
--- a/pkgs/games/mindustry/default.nix
+++ b/pkgs/games/mindustry/default.nix
@@ -86,7 +86,7 @@ let
     popd
   '';
 
-  gradle = (gradle_6.override (old: { java = jdk; }));
+  gradle = (gradle_6.override (_old: { java = jdk; }));
 
   # fake build to pre-download deps into fixed-output derivation
   deps = stdenv.mkDerivation {
diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
index edc8147a2b77..af001d4b7207 100644
--- a/pkgs/games/openmw/default.nix
+++ b/pkgs/games/openmw/default.nix
@@ -19,7 +19,7 @@
 
 let
   openscenegraph_openmw = (openscenegraph.override { colladaSupport = true; })
-    .overrideDerivation (self: {
+    .overrideDerivation (_self: {
       src = fetchFromGitHub {
         owner = "OpenMW";
         repo = "osg";
diff --git a/pkgs/games/openttd/jgrpp.nix b/pkgs/games/openttd/jgrpp.nix
index 19f50ab780e3..3e0816025e21 100644
--- a/pkgs/games/openttd/jgrpp.nix
+++ b/pkgs/games/openttd/jgrpp.nix
@@ -1,6 +1,6 @@
 { fetchFromGitHub, openttd, ... }:
 
-openttd.overrideAttrs (oldAttrs: rec {
+openttd.overrideAttrs (_oldAttrs: rec {
   pname = "openttd-jgrpp";
   version = "0.44.0";
 
diff --git a/pkgs/games/runescape-launcher/default.nix b/pkgs/games/runescape-launcher/default.nix
index 8b678d792fcb..530607904aec 100644
--- a/pkgs/games/runescape-launcher/default.nix
+++ b/pkgs/games/runescape-launcher/default.nix
@@ -90,7 +90,7 @@ in
   */
   buildFHSUserEnv {
    name = "RuneScape";
-   targetPkgs = pkgs: [
+   targetPkgs = _pkgs: [
      runescape
      dpkg glibc gcc-unwrapped
      libSM libXxf86vm libX11 glib pango cairo gtk2-x11 zlib openssl
@@ -98,6 +98,6 @@ in
      xorg.libX11
      SDL2 xorg_sys_opengl libGL
    ];
-   multiPkgs = pkgs: [ libGL ];
+   multiPkgs = _pkgs: [ libGL ];
    runScript = "runescape-launcher";
 }
diff --git a/pkgs/games/steam/default.nix b/pkgs/games/steam/default.nix
index 430a2b3a67de..75ca82427cfd 100644
--- a/pkgs/games/steam/default.nix
+++ b/pkgs/games/steam/default.nix
@@ -31,6 +31,6 @@ let
     selfHostHost = pkgsHostHost.${steamPackagesAttr};
     selfTargetTarget = pkgsTargetTarget.${steamPackagesAttr};
   };
-  keep = self: { };
-  extra = spliced0: { };
+  keep = _self: { };
+  extra = _spliced0: { };
 in lib.makeScopeWithSplicing splicePackages newScope otherSplices keep extra steamPackagesFun
diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index c5fba68b22a1..af76b99a7a51 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -1,7 +1,7 @@
 { config, lib, writeScript, buildFHSUserEnv, steam, glxinfo-i686
 , steam-runtime-wrapped, steam-runtime-wrapped-i686 ? null
-, extraPkgs ? pkgs: [ ] # extra packages to add to targetPkgs
-, extraLibraries ? pkgs: [ ] # extra packages to add to multiPkgs
+, extraPkgs ? _pkgs: [ ] # extra packages to add to targetPkgs
+, extraLibraries ? _pkgs: [ ] # extra packages to add to multiPkgs
 , extraProfile ? "" # string to append to profile
 , runtimeOnly ? false
 , runtimeShell
diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
index 191d8c218070..26a26185de27 100644
--- a/pkgs/games/unvanquished/default.nix
+++ b/pkgs/games/unvanquished/default.nix
@@ -60,7 +60,7 @@ let
 
   fhsEnv = buildFHSUserEnv {
     name = "unvanquished-fhs-wrapper";
-    targetPkgs = pkgs: [ libstdcpp-preload-for-unvanquished-nacl ];
+    targetPkgs = _pkgs: [ libstdcpp-preload-for-unvanquished-nacl ];
   };
 
   wrapBinary = binary: wrappername: ''
