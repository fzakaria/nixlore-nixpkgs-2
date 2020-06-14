From: "Lila" <lila91142@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] haskell: Make callPackage overridable
Date: Sun, 14 Jun 2020 00:46:24 +0000
Message-ID: <90271.patch.8c8a678bc14e@nixpkgs.nixlore.dev>
In-Reply-To: <90271@nixpkgs.nixlore.dev>
References: <90271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90271/commits/8c8a678bc14e8ebf368ba68b3d7413a7968f460c
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/make-package-set.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index ac65fad35270..738f0b08839d 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -169,7 +169,7 @@ let
       };
     });
 
-in package-set { inherit pkgs stdenv callPackage; } self // {
+in package-set { inherit pkgs stdenv; inherit (self) callPackage; } self // {
 
     inherit mkDerivation callPackage haskellSrc2nix hackage2nix buildHaskellPackages;
 
@@ -248,7 +248,7 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
     ghcWithHoogle = selectFrom:
       let
         packages = selectFrom self;
-        hoogle = callPackage ./hoogle.nix {
+        hoogle = self.callPackage ./hoogle.nix {
           inherit packages;
         };
       in withPackages (packages ++ [ hoogle ]);
