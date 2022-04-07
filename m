From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] haskell.compiler.ghc8107Binary: build on aarch64 on Hydra
Date: Thu, 07 Apr 2022 00:04:35 +0000
Message-ID: <167612.patch.f2f10367b9e1@nixpkgs.nixlore.dev>
In-Reply-To: <167612@nixpkgs.nixlore.dev>
References: <167612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167612/commits/f2f10367b9e1b955d4f0fdf41ba6d44daac05a89
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to local testing, the bindist is below 1GB on
aarch64-linux which is below the Hydra output limit.
---
 pkgs/development/compilers/ghc/8.10.7-binary.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
index 7b10f60affda..bf3ace0240c5 100644
--- a/pkgs/development/compilers/ghc/8.10.7-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.7-binary.nix
@@ -418,7 +418,6 @@ stdenv.mkDerivation rec {
     # long as the evaluator runs on a platform that supports
     # `pkgsMusl`.
     platforms = builtins.attrNames ghcBinDists.${distSetName};
-    hydraPlatforms = builtins.filter (p: minimal || p != "aarch64-linux") platforms;
     maintainers = with lib.maintainers; [
       prusnak
       domenkozar
