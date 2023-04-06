From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] haskell.compiler.{ghc96,ghcHEAD}: explicitly provide build->build cc
Date: Thu, 06 Apr 2023 14:19:24 +0000
Message-ID: <225000.patch.563136d9903b@nixpkgs.nixlore.dev>
In-Reply-To: <225000@nixpkgs.nixlore.dev>
References: <225000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225000/commits/563136d9903b299ea48cf236b9aef140498ca72a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like in a lot of cases the build->build compiler is propagated (?)
somehow, but we can also provide it explicitly and have it accompany the
stage0 GHC explicitly by setting the *_STAGE0 environment variables.
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index fb936501dc1d..eaac895cb628 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -10,6 +10,7 @@
 
 { lib
 , stdenv
+, pkgsBuildBuild
 , pkgsBuildTarget
 , pkgsHostTarget
 , targetPackages
@@ -295,6 +296,10 @@ stdenv.mkDerivation ({
     export RANLIB="${targetCC.bintools.bintools}/bin/${targetCC.bintools.targetPrefix}ranlib"
     export READELF="${targetCC.bintools.bintools}/bin/${targetCC.bintools.targetPrefix}readelf"
     export STRIP="${bintoolsFor.strip}/bin/${bintoolsFor.strip.targetPrefix}strip"
+    # CC_FOR_BUILD etc. become CC_STAGE0
+    export CC_STAGE0="$CC_FOR_BUILD"
+    export AR_STAGE0="$AR_FOR_BUILD"
+    export LD_STAGE0="$LD_FOR_BUILD"
   '' + lib.optionalString (stdenv.targetPlatform.linker == "cctools") ''
     export OTOOL="${targetCC.bintools.bintools}/bin/${targetCC.bintools.targetPrefix}otool"
     export INSTALL_NAME_TOOL="${bintoolsFor.install_name_tool}/bin/${bintoolsFor.install_name_tool.targetPrefix}install_name_tool"
@@ -416,6 +421,10 @@ stdenv.mkDerivation ({
   # For building runtime libs
   depsBuildTarget = toolsForTarget;
 
+  depsBuildBuild = [
+    pkgsBuildBuild.targetPackages.stdenv.cc
+  ];
+
   buildInputs = [ perl bash ] ++ (libDeps hostPlatform);
 
   depsTargetTarget = map lib.getDev (libDeps targetPlatform);
