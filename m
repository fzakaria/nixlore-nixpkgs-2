From: "taylorsnead-outschool" <taylor@outschool.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn2nix-moretea: Support custom fetch functions
Date: Mon, 04 Oct 2021 19:06:26 +0000
Message-ID: <140510.patch.57fdf42c8594@nixpkgs.nixlore.dev>
In-Reply-To: <140510@nixpkgs.nixlore.dev>
References: <140510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140510/commits/57fdf42c8594f691d49da90b9df560ed44cda90d
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change allows callers of mkYarnPackage or mkYarnWorkspace to pass
`yarnNixOverrides` as an argument that can define `fetchurl` or
`fetchgit` for the specific package being built.

This is useful for passing extra arguments to `fetchurl`, for example,
that define authentication headers for private NPM registries.
---
 .../tools/yarn2nix-moretea/yarn2nix/default.nix     | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
index cba0227fd1fa..8e6f3edde5a7 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
@@ -48,9 +48,9 @@ in rec {
 
   # Loads the generated offline cache. This will be used by yarn as
   # the package source.
-  importOfflineCache = yarnNix:
+  importOfflineCache = yarnNix: overrides:
     let
-      pkg = callPackage yarnNix { };
+      pkg = callPackage yarnNix overrides;
     in
       pkg.offline_cache;
 
@@ -68,6 +68,7 @@ in rec {
     packageJSON,
     yarnLock,
     yarnNix ? mkYarnNix { inherit yarnLock; },
+    yarnNixOverrides ? {},
     yarnFlags ? defaultYarnFlags,
     pkgConfig ? {},
     preBuild ? "",
@@ -75,7 +76,7 @@ in rec {
     workspaceDependencies ? [], # List of yarn packages
   }:
     let
-      offlineCache = importOfflineCache yarnNix;
+      offlineCache = importOfflineCache yarnNix yarnNixOverrides;
 
       extraBuildInputs = (lib.flatten (builtins.map (key:
         pkgConfig.${key}.buildInputs or []
@@ -158,6 +159,7 @@ in rec {
     src,
     packageJSON ? src + "/package.json",
     yarnLock ? src + "/yarn.lock",
+    yarnNixOverrides ? {},
     packageOverrides ? {},
     ...
   }@attrs:
@@ -213,7 +215,7 @@ in rec {
         inherit name;
         value = mkYarnPackage (
           builtins.removeAttrs attrs ["packageOverrides"]
-          // { inherit src packageJSON yarnLock workspaceDependencies; }
+          // { inherit src packageJSON yarnLock yarnNixOverrides workspaceDependencies; }
           // lib.attrByPath [name] {} packageOverrides
         );
       })
@@ -227,6 +229,7 @@ in rec {
     packageJSON ? src + "/package.json",
     yarnLock ? src + "/yarn.lock",
     yarnNix ? mkYarnNix { inherit yarnLock; },
+    yarnNixOverrides ? {},
     yarnFlags ? defaultYarnFlags,
     yarnPreBuild ? "",
     yarnPostBuild ? "",
@@ -253,7 +256,7 @@ in rec {
         preBuild = yarnPreBuild;
         postBuild = yarnPostBuild;
         workspaceDependencies = workspaceDependenciesTransitive;
-        inherit packageJSON pname version yarnLock yarnNix yarnFlags pkgConfig;
+        inherit packageJSON pname version yarnLock yarnNix yarnFlags pkgConfig yarnNixOverrides;
       };
 
       publishBinsFor_ = unlessNull publishBinsFor [pname];
