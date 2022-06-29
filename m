From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: Unalias RunCommandNoCCLocal
Date: Wed, 29 Jun 2022 19:21:31 +0000
Message-ID: <179609.patch.d27e6f2d0522@nixpkgs.nixlore.dev>
In-Reply-To: <179609@nixpkgs.nixlore.dev>
References: <179609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179609/commits/d27e6f2d052214b21cbbbe2efc6ab46615ae3ee5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/make-package-set.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 579f6a350b04..9d35d198825f 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -549,7 +549,7 @@ in package-set { inherit pkgs lib callPackage; } self // {
       src,
       name ? if src?name then "${src.name}-sdist.tar.gz" else "source.tar.gz"
     }:
-      pkgs.runCommandNoCCLocal name
+      pkgs.runCommandLocal name
         {
           inherit src;
           nativeBuildInputs = [ buildHaskellPackages.cabal-install ];
