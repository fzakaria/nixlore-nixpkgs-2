From: "Harendra Kumar" <harendra@composewell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add benchmark support in shellFor
Date: Sun, 01 Nov 2020 06:58:45 +0000
Message-ID: <102323.patch.3a89eb21833d@nixpkgs.nixlore.dev>
In-Reply-To: <102323@nixpkgs.nixlore.dev>
References: <102323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102323/commits/3a89eb21833da4152c90c774c0ffb82c4f2b32a6
X-GitHub-Login: harendra-kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Benchmark dependencies are not included by shellFor unless we pass
`doBenchmark = true` when generating the derivation.  This commit
passes doBenchmark argument from shellFor to the derivation so that
benchmark dependencies get included.
---
 pkgs/development/haskell-modules/make-package-set.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 1418cfef0574..cc05c2e74dda 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -311,6 +311,7 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
               inherit pname;
               version = "0";
               license = null;
+              doBenchmark = args.doBenchmark or false;
             } // packageInputs;
 
           in self.mkDerivation genericBuilderArgs;
