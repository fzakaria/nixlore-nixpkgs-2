From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome: switch to makeScopeWithSplicing, and remove with self
Date: Wed, 12 Jan 2022 12:09:59 +0000
Message-ID: <154751.patch.55460106baa0@nixpkgs.nixlore.dev>
In-Reply-To: <154751@nixpkgs.nixlore.dev>
References: <154751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154751/commits/55460106baa016dcf674da9accd417e7893857f7
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 2b36373e2bf9..0eb20c793a9d 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -1,6 +1,14 @@
-{ config, pkgs, lib }:
-
-lib.makeScope pkgs.newScope (self: with self; {
+{ config, pkgs, lib, splicePackages, newScope
+, pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget, pkgsHostHost, pkgsTargetTarget }:
+
+lib.makeScopeWithSplicing splicePackages newScope {
+  selfBuildBuild = pkgsBuildBuild.gnome;
+  selfBuildHost = pkgsBuildHost.gnome;
+  selfBuildTarget = pkgsBuildTarget.gnome;
+  selfHostHost = pkgsHostHost.gnome;
+  selfTargetTarget = pkgsTargetTarget.gnome or {};
+} (self: { }) (spliced0: { })
+(self: let inherit (self) callPackage; in {
   updateScript = callPackage ./update.nix { };
 
   /* Remove packages of packagesToRemove from packages, based on their names
@@ -19,7 +27,7 @@ lib.makeScope pkgs.newScope (self: with self; {
       lib.filter (x: !(builtins.elem (lib.getName x) namesToRemove)) packages;
 
   libsoup = pkgs.libsoup.override { gnomeSupport = true; };
-  libchamplain = pkgs.libchamplain.override { libsoup = libsoup; };
+  libchamplain = pkgs.libchamplain.override { libsoup = self.libsoup; };
 
 # ISO installer
 # installerIso = callPackage ./installer.nix {};
