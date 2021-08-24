From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] top-level/release-haskell.nix: fix remaining references to ghc8104
Date: Tue, 24 Aug 2021 00:16:32 +0000
Message-ID: <135489.patch.b2723cf4e1a7@nixpkgs.nixlore.dev>
In-Reply-To: <135489@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489/commits/b2723cf4e1a754fa27c4791a69346f9802dab5e1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attribute was removed in cb330ce4f05f5a6e2da3021e9cbf4ea2eb592631.
---
 pkgs/top-level/release-haskell.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index d68b0605dddb..a987dc579dcb 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -278,14 +278,14 @@ let
       # Test some statically linked packages to catch regressions
       # and get some cache going for static compilation with GHC.
       # Use integer-simple to avoid GMP linking problems (LGPL)
-      pkgsStatic.haskell.packages.integer-simple.ghc8104 =
+      pkgsStatic.haskell.packages.integer-simple.ghc8106 =
         removePlatforms
           [
             "aarch64-linux" # times out on Hydra
             "x86_64-darwin" # TODO: reenable when static libiconv works on darwin
           ]
           {
-            inherit (packagePlatforms pkgs.pkgsStatic.haskell.packages.integer-simple.ghc8104)
+            inherit (packagePlatforms pkgs.pkgsStatic.haskell.packages.integer-simple.ghc8106)
               hello
               lens
               random
@@ -379,7 +379,7 @@ let
         constituents = accumulateDerivations [
           jobs.pkgsMusl.haskell.compiler.ghc8102Binary
           jobs.pkgsMusl.haskell.compiler.ghc884
-          jobs.pkgsMusl.haskell.compiler.ghc8104
+          jobs.pkgsMusl.haskell.compiler.ghc8106
           jobs.pkgsMusl.haskell.compiler.ghc901
         ];
       };
@@ -394,9 +394,9 @@ let
           ];
         };
         constituents = accumulateDerivations [
-          jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.hello
-          jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.lens
-          jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.random
+          jobs.pkgsStatic.haskell.packages.integer-simple.ghc8106.hello
+          jobs.pkgsStatic.haskell.packages.integer-simple.ghc8106.lens
+          jobs.pkgsStatic.haskell.packages.integer-simple.ghc8106.random
         ];
       };
     }
