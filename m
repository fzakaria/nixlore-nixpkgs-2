From: "exi" <reno@reckling.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix builder to work with seperate ghc version.
Date: Mon, 18 Jul 2022 23:13:07 +0000
Message-ID: <182023.patch.6d714ef448a4@nixpkgs.nixlore.dev>
In-Reply-To: <182023@nixpkgs.nixlore.dev>
References: <182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182023/commits/6d714ef448a417b8f845430fe9f3b9dc04557369
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index bf1f2c387ad9..cf7bf168f617 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -196,6 +196,7 @@ let
     "--prefix=$out"
     "--libdir=\\$prefix/lib/\\$compiler"
     "--libsubdir=\\$abi/\\$libname"
+    "--with-compiler=${ghcCommand}"
     (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghcNameWithPrefix}")
     (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
   ] ++ optionals stdenv.hasCC [
@@ -273,11 +274,11 @@ let
   setupCommand = "./Setup";
 
   ghcCommand' = if isGhcjs then "ghcjs" else "ghc";
-  ghcCommand = "${ghc.targetPrefix}${ghcCommand'}";
+  ghcCommand = "${ghc}/bin/${ghc.targetPrefix}${ghcCommand'}";
 
   ghcNameWithPrefix = "${ghc.targetPrefix}${ghc.haskellCompilerName}";
 
-  nativeGhcCommand = "${nativeGhc.targetPrefix}ghc";
+  nativeGhcCommand = "${nativeGhc}/bin/${nativeGhc.targetPrefix}ghc";
 
   buildPkgDb = ghcName: packageConfDir: ''
     # If this dependency has a package database, then copy the contents of it,
