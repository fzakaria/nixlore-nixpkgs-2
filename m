From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/39] haskell: remove override of integer-gmp
Date: Sat, 09 Apr 2022 20:58:06 +0000
Message-ID: <168049.patch.1be5cae549b0@nixpkgs.nixlore.dev>
In-Reply-To: <168049@nixpkgs.nixlore.dev>
References: <168049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168049/commits/1be5cae549b0f8a85915062450808ce58939bac1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that integer-gmp is already set to null for all compilers,
so there is no need to explicitly set it to null in the integer-simple
and native-bignum package sets.
---
 pkgs/top-level/haskell-packages.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 9e77eecaed4b..c040e8c722ac 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -259,10 +259,7 @@ in {
             overrides =
               pkgs.lib.composeExtensions
                 (oldAttrs.overrides or (_: _: {}))
-                (_: _: {
-                  integer-simple = null;
-                  integer-gmp = null;
-                });
+                (_: _: { integer-simple = null; });
           })
         );
 
@@ -274,14 +271,10 @@ in {
       in
       pkgs.lib.genAttrs nativeBignumGhcNames
         (name:
-          packages.${name}.override (oldAttrs: {
+          packages.${name}.override {
             ghc = bh.compiler.native-bignum.${name};
             buildHaskellPackages = bh.packages.native-bignum.${name};
-            overrides =
-              pkgs.lib.composeExtensions
-                (oldAttrs.overrides or (_: _: {}))
-                (_: _: { integer-gmp = null; });
-          })
+          }
         );
   };
 }
