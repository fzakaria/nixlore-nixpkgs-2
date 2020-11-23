From: "Merkhad Luigton" <fusekai@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc8102: bootstrap with ghc8102BinaryMinimal on aarch32
Date: Mon, 23 Nov 2020 16:38:52 +0000
Message-ID: <104683.patch.3ebd278b2eb6@nixpkgs.nixlore.dev>
In-Reply-To: <104683@nixpkgs.nixlore.dev>
References: <104683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104683/commits/3ebd278b2eb63c916d8569df0cd604faa34a0ee3
X-GitHub-Login: Fuseteam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc refuses to evaluate on armhf even tho ghc does provide binaries for the arch
---
 pkgs/top-level/haskell-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index e613b931d631..2d25ea149a92 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -96,7 +96,7 @@ in {
     };
     ghc8102 = callPackage ../development/compilers/ghc/8.10.2.nix {
       # aarch64 ghc865Binary gets SEGVs due to haskell#15449 or similar
-      bootPkgs = if stdenv.isAarch64 then
+      bootPkgs = if stdenv.isAarch64 || stdenv.isAarch32 then
           packages.ghc8102BinaryMinimal
         else
           packages.ghc865Binary;
