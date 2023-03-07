From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivial-builders.writeShellApplication: use unwrapped shellcheck
Date: Tue, 07 Mar 2023 19:23:45 +0000
Message-ID: <220030.patch.b1e6e553faf3@nixpkgs.nixlore.dev>
In-Reply-To: <220030@nixpkgs.nixlore.dev>
References: <220030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220030/commits/b1e6e553faf3276ec478ae47878b0dab19504342
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

originally done in 62e1d58a6fbced03205afd00ec0e896d2ac26c45

but

reverted in 6d8041b0532c8b51a93f68c9737feecbb195d32a

because it contained many haskell deps
---
 pkgs/build-support/trivial-builders.nix | 6 ++++--
 pkgs/top-level/stage.nix                | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index ce3dfc83e18e..d8b4ae5dd97f 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, shellcheck }:
+{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, shellcheck, haskell }:
 
 let
   inherit (lib)
@@ -341,7 +341,9 @@ rec {
         if checkPhase == null then ''
           runHook preCheck
           ${stdenv.shellDryRun} "$target"
-          ${lib.getExe shellcheck} "$target"
+          # use shellcheck which does not include docs
+          # pandoc takes long to build and documentation isn't needed for in nixpkgs usage
+          ${lib.getExe (haskell.lib.compose.justStaticExecutables shellcheck.unwrapped)} "$target"
           runHook postCheck
         ''
         else checkPhase;
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 2b503bce7c04..b796b26307e7 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -103,7 +103,7 @@ let
   trivialBuilders = self: super:
     import ../build-support/trivial-builders.nix {
       inherit lib;
-      inherit (self) runtimeShell stdenv stdenvNoCC;
+      inherit (self) runtimeShell stdenv stdenvNoCC haskell;
       inherit (self.pkgsBuildHost) shellcheck;
       inherit (self.pkgsBuildHost.xorg) lndir;
     };
