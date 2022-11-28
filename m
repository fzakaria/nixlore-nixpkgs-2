From: "Gabriella Gonzalez" <gabriella@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/90] Move `installDistPhase` to `postPhases`
Date: Mon, 28 Nov 2022 19:50:16 +0000
Message-ID: <203499.patch.7230b9c22c66@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/7230b9c22c668300780e2f72878b5c3d93d587bf
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two reasons for doing this:

- We can get rid of the hack to remove the dist output from the outputs

- We can ensure that any changes that happen in the install phase are
  correctly reflected in the `dist` export
---
 pkgs/development/haskell-modules/generic-builder.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 9af1f1deec9e..4ff3ee896361 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -240,6 +240,8 @@ let
     "--ghc-options=-haddock"
   ];
 
+  postPhases = optional doInstallDist [ "installDistPhase" ];
+
   setupCompileFlags = [
     (optionalString (!coreSetup) "-${nativePackageDbFlag}=$setupPackageConfDir")
     (optionalString enableParallelBuilding (parallelBuildingFlags))
@@ -318,8 +320,7 @@ stdenv.mkDerivation ({
 
   prePhases = ["setupCompilerEnvironmentPhase"];
   preConfigurePhases = ["compileBuildDriverPhase"];
-  preInstallPhases =
-    ["haddockPhase"] ++ optional doInstallDist "installDistPhase";
+  preInstallPhases = ["haddockPhase"];
 
   inherit src;
 
@@ -733,10 +734,7 @@ stdenv.mkDerivation ({
 // optionalAttrs (args ? preFixup)               { inherit preFixup; }
 // optionalAttrs (args ? postFixup)              { inherit postFixup; }
 // optionalAttrs (args ? dontStrip)              { inherit dontStrip; }
-// optionalAttrs enableSeparateDistOutput {
-     # Don't strip the dist output
-     preFixupHooks = [ "outputs=(\${outputs[@]/dist})" ];
-   }
+// optionalAttrs (postPhases != [])              { inherit postPhases; }
 // optionalAttrs (stdenv.buildPlatform.libc == "glibc"){ LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive"; }
 )
 )
