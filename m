From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] julia: Refine build system
Date: Fri, 30 Dec 2022 17:02:08 +0000
Message-ID: <208379.patch.36c2e7a42dcc@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/36c2e7a42dcc3d9601fd7c088473880440f0d1ec
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Make lib, packages, and help functions from build-julia-package.nix
  available to Julia packages to facilitate overwriting the
  buildPhase and add non Julia dependencies.

- Remove temporary and log files after build to avoid collisions
---
 .../compilers/julia/build-julia-package.nix       | 14 ++++++++++----
 pkgs/development/julia-modules/default.nix        |  7 ++++++-
 pkgs/top-level/julia-packages.nix                 | 15 ++++++++++++---
 3 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
index bbbcbe097cfe..8200e1c68627 100644
--- a/pkgs/development/compilers/julia/build-julia-package.nix
+++ b/pkgs/development/compilers/julia/build-julia-package.nix
@@ -5,6 +5,9 @@
 , file
 , julia
 , computeRequiredJuliaPackages
+, computeJuliaDepotPath
+, computeJuliaLoadPath
+, computeJuliaArtifacts
 }:
 
 # Build an individual package
@@ -49,16 +52,15 @@
 
 let
   requiredJuliaPackages' = computeRequiredJuliaPackages requiredJuliaPackages;
+  juliaDepotPath = computeJuliaDepotPath requiredJuliaPackages';
+  juliaLoadPath = computeJuliaLoadPath requiredJuliaPackages';
+  juliaArtifacts = computeJuliaArtifacts requiredJuliaPackages';
 
-  juliaDepotPath = lib.concatMapStringsSep ":" (p: p + "/shared/julia") requiredJuliaPackages';
-  juliaLoadPath = lib.concatMapStringsSep ":" (p: p + "/share/julia/packages") requiredJuliaPackages';
 
   # Must use attrs.nativeBuildInputs before they are removed by the removeAttrs
   # below, or everything fails.
   nativeBuildInputs' = [ julia file patchelf ] ++ nativeBuildInputs;
 
-  juliaArtifacts = lib.filter (p: p ? isJuliaArtifact && p.isJuliaArtifact == true) requiredJuliaPackages';
-
   # This step is required because when
   # a = { test = [ "a" "b" ]; }; b = { test = [ "c" "d" ]; };
   # (a // b).test = [ "c" "d" ];
@@ -130,6 +132,10 @@ in stdenv.mkDerivation ({
 
     julia -e 'import ${attrs.pname}'
 
+    # these may cause collisions
+    rm -r $out/share/julia/logs || true
+    rm -r $out/share/julia/scratchspaces || true
+
     runHook postBuild
   '';
 
diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
index fafa0c86ab4f..4db569473420 100644
--- a/pkgs/development/julia-modules/default.nix
+++ b/pkgs/development/julia-modules/default.nix
@@ -1,6 +1,11 @@
-{ fetchurl
+{ pkgs
+, lib
+, fetchurl
 , juliaPkgs
 , computeRequiredJuliaPackages
+, computeJuliaDepotPath
+, computeJuliaLoadPath
+, computeJuliaArtifacts
 }:
 
 with juliaPkgs;
diff --git a/pkgs/top-level/julia-packages.nix b/pkgs/top-level/julia-packages.nix
index 9cc075d10f4f..6107c3aad9cb 100644
--- a/pkgs/top-level/julia-packages.nix
+++ b/pkgs/top-level/julia-packages.nix
@@ -14,7 +14,7 @@ makeScope newScope (self:
     buildJuliaPackage = callPackage ../development/compilers/julia/build-julia-package.nix {
       inherit lib stdenv;
       inherit julia;
-      inherit computeRequiredJuliaPackages;
+      inherit computeRequiredJuliaPackages computeJuliaDepotPath computeJuliaLoadPath computeJuliaArtifacts;
     };
 
     # Given a list of required Julia package derivations, get a list of
@@ -27,10 +27,15 @@ makeScope newScope (self:
                   ++ (foldr (p: a: a ++ (dependencies p.requiredJuliaPackages)) [] (filter hasJuliaPackage  packages')));
       in unique packages ++ (dependencies packages);
 
+    computeJuliaDepotPath = jpkgs: lib.concatMapStringsSep ":" (p: p + "/shared/julia") jpkgs;
+    computeJuliaLoadPath = jpkgs: lib.concatMapStringsSep ":" (p: p + "/share/julia/packages") jpkgs;
+    computeJuliaArtifacts = jpkgs: lib.filter (p: p ? isJuliaArtifact && p.isJuliaArtifact == true) jpkgs;
+
     # The pname must correspond to the name 'PkgName' of the package
     # as used in the Julia command "using PkgName".
     juliaPkgsList = callPackage ../development/julia-modules {
-      inherit juliaPkgs;
+      inherit juliaPkgs pkgs lib;
+      inherit computeRequiredJuliaPackages computeJuliaDepotPath computeJuliaLoadPath computeJuliaArtifacts;
     };
 
     # Build the attribute set of the Julia packages from the packages definitions.
@@ -44,6 +49,10 @@ makeScope newScope (self:
 
     inherit callPackage buildJuliaPackage computeRequiredJuliaPackages;
 
-    pkgs = juliaPkgs // { inherit buildJuliaPackage computeRequiredJuliaPackages juliaPackagesFromList; };
+    pkgs = juliaPkgs // {
+      inherit buildJuliaPackage computeRequiredJuliaPackages;
+      inherit juliaPackagesFromList computeJuliaDepotPath;
+      inherit computeJuliaLoadPath computeJuliaArtifacts;
+    };
 
   })
