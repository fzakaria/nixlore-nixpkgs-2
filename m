From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git.bintools: fix eval
Date: Thu, 23 Feb 2023 10:45:48 +0000
Message-ID: <217824.patch.d0ec1bf77e85@nixpkgs.nixlore.dev>
In-Reply-To: <217824@nixpkgs.nixlore.dev>
References: <217824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217824/commits/d0ec1bf77e8598cf508019b0ddd332f5bb99d1b2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was probably missed because llvmPackages_git is only evaluated as an
alias.

Fixes: cdb39a86e0d ("treewide: use optionalString")
---
 pkgs/development/compilers/llvm/git/bintools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/git/bintools/default.nix b/pkgs/development/compilers/llvm/git/bintools/default.nix
index 3162b0d41e02..c7b20dd28e23 100644
--- a/pkgs/development/compilers/llvm/git/bintools/default.nix
+++ b/pkgs/development/compilers/llvm/git/bintools/default.nix
@@ -1,4 +1,4 @@
-{ runCommand, stdenv, llvm, lld, version }:
+{ lib, runCommand, stdenv, llvm, lld, version }:
 
 let
   prefix = lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) "${stdenv.targetPlatform.config}-";
