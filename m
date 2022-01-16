From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: switch to makeScopeWithSplicing
Date: Sun, 16 Jan 2022 02:30:25 +0000
Message-ID: <154751.c1013797544@nixpkgs.nixlore.dev>
In-Reply-To: <154751@nixpkgs.nixlore.dev>
References: <154751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154751#issuecomment-1013797544
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ugly patch seems to work:

```diff
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -1,12 +1,12 @@
-{ config, pkgs, lib, splicePackages, newScope
+{ config, pkgs, lib, splicePackages, newScope, isSpliced ? false
 , pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget, pkgsHostHost, pkgsTargetTarget }:
 
 lib.makeScopeWithSplicing splicePackages newScope {
-  selfBuildBuild = pkgsBuildBuild.gnome;
-  selfBuildHost = pkgsBuildHost.gnome;
-  selfBuildTarget = pkgsBuildTarget.gnome;
-  selfHostHost = pkgsHostHost.gnome;
-  selfTargetTarget = pkgsTargetTarget.gnome or {};
+  selfBuildBuild = pkgsBuildBuild.gnome.override { isSpliced = true; };
+  selfBuildHost = pkgsBuildHost.gnome.override { isSpliced = true; };
+  selfBuildTarget = pkgsBuildTarget.gnome.override { isSpliced = true; };
+  selfHostHost = pkgsHostHost.gnome.override { isSpliced = true; };
+  selfTargetTarget = if pkgsTargetTarget ? gnome then pkgsTargetTarget.gnome.override { isSpliced = true; } else { };
 } (self: { }) (spliced0: { })
 (self: let inherit (self) callPackage; in {
   updateScript = callPackage ./update.nix { };
@@ -288,7 +288,7 @@ lib.makeScopeWithSplicing splicePackages newScope {
   gnome-autoar = callPackage ./misc/gnome-autoar { };
 
   gnome-packagekit = callPackage ./misc/gnome-packagekit { };
-}) // lib.optionalAttrs (config.allowAliases or true) {
+}) // lib.optionalAttrs (config.allowAliases or true && !isSpliced) {
 #### Legacy aliases. They need to be outside the scope or they will shadow the attributes from parent scope.
 
   bijiben = throw "The ‘gnome.bijiben’ alias was removed on 2022-01-13. Please use ‘gnome.gnome-notes’ directly."; # added 2018-09-26
```
