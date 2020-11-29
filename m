From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: treewide: splice more nested package sets
Date: Sun, 29 Nov 2020 15:49:43 +0000
Message-ID: <105374.patch.358d62868d92@nixpkgs.nixlore.dev>
In-Reply-To: <105374@nixpkgs.nixlore.dev>
References: <105374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105374/commits/358d62868d9270c724c5bc342cda81e45fbac8c2
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far this just has some functions that might come in handy. Next step
is to find package sets that provide things used as non-buildInputs
(most of them seem to not fit that?).

I've always hated this splicing monster. Maybe others can tell me where
this might be worth it.

CC @FRidh @globin
---
 lib/customisation.nix                            |  1 +
 pkgs/development/interpreters/python/default.nix |  4 +---
 pkgs/top-level/splice.nix                        | 11 +++++++++++
 3 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 37a7951896b0..ae507807b4d9 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -231,6 +231,7 @@ rec {
       } // keep self;
       self = f self // {
         newScope = scope: newScope (spliced // scope);
+        makeScopeWithSplicing = makeScopeWithSplicing splicePackages self.newScope;
         callPackage = newScope spliced; # == self.newScope {};
         # N.B. the other stages of the package set spliced in are *not*
         # overridden.
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 2f350738238e..e8043325c2f0 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -69,9 +69,7 @@ with pkgs;
               recursivePthLoader
             ;
           };
-        in lib.makeScopeWithSplicing
-          pkgs.splicePackages
-          pkgs.newScope
+        in pkgs.makeScopeWithSplicing
           otherSplices
           keep
           (lib.extends overrides pythonPackagesFun))
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index a093442d3698..fb3c5d531705 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -131,6 +131,17 @@ in
 
   newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
 
+  makeScopeWithSplicing = lib.makeScopeWithSplicing splicePackages pkgs.newScope;
+
+  topProjectedSpliced = attr: {
+    selfBuildBuild   = pkgs.pkgsBuildBuild.${attr};
+    selfBuildHost    = pkgs.pkgsBuildHost.${attr};
+    selfBuildTarget  = pkgs.pkgsBuildTarget.${attr};
+    selfHostHost     = pkgs.pkgsHostHost.${attr};
+    selfHostTarget   = pkgs.pkgsHostTarget.${attr};
+    selfTargetTarget = pkgs.pkgsTargetTarget.${attr} or {};
+  };
+
   # Haskell package sets need this because they reimplement their own
   # `newScope`.
   __splicedPackages = splicedPackages // { recurseForDerivations = false; };
