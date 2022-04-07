From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] checkpointedBuilds: rename buildOut to checkpointedBuildArtifacts
Date: Thu, 07 Apr 2022 09:50:15 +0000
Message-ID: <167670.patch.1cd6b7fdc37c@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670/commits/1cd6b7fdc37cdc7a4a31c87aa31e4ebf5ed930c8
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-incremental.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/build-incremental.nix b/pkgs/build-support/build-incremental.nix
index b8402b8aadff..6cdf07f0b801 100644
--- a/pkgs/build-support/build-incremental.nix
+++ b/pkgs/build-support/build-incremental.nix
@@ -9,7 +9,7 @@ rec {
     *
     * To build a project incrementaly follow these steps:
     * - run prepareIncrementalBuild on the desired derivation
-    *   e.G `buildOutput = (pkgs.buildIncremental.prepareIncrementalBuild pkgs.virtualbox).buildOut;`
+    *   e.G `incrementalBuildArtifacts = (pkgs.buildIncremental.prepareIncrementalBuild pkgs.virtualbox).incrementalBuildArtifacts;`
     * - change something you want in the sources of the package( e.G using source override)
     *   changedVBox = pkgs.virtuabox.overrideAttrs (old: {
     *      src = path/to/vbox/sources;
@@ -18,12 +18,12 @@ rec {
     * - enjoy shorter build times
   */
   prepareIncrementalBuild = drv: drv.overrideAttrs (old: {
-    outputs = (old.outputs or [ "out" ]) ++ [ "buildOut" ];
+    outputs = (old.outputs or [ "out" ]) ++ [ "incrementalBuildArtifacts" ];
     installPhase = pkgs.lib.optionalString (!(builtins.hasAttr "outputs" old)) ''
       mkdir -p $out
     '' + (old.installPhase or "") + ''
-      mkdir -p $buildOut
-      cp -r ./* $buildOut/
+      mkdir -p $incrementalBuildArtifacts
+      cp -r ./* $incrementalBuildArtifacts/
     '';
   });
 
@@ -32,8 +32,8 @@ rec {
     *
     * Usage:
     * let
-    *   buildOutput = (prepareIncrementalBuild drv).buildOut
-    * in mkIncrementalBuild drv buildOutput
+    *   incrementalBuildArtifacts = (prepareIncrementalBuild drv).incrementalBuildArtifacts
+    * in mkIncrementalBuild drv incrementalBuildArtifacts
   */
   mkIncrementalBuild = drv: previousBuildArtifacts: drv.overrideAttrs (old: {
     prePatch = ''
