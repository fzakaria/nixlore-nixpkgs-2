From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] stack: switch to building with ghc8107
Date: Fri, 18 Feb 2022 17:24:53 +0000
Message-ID: <160733.patch.05f768bc9e61@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733/commits/05f768bc9e61de5852a64b2f51918d5971ee8cd9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stack-2.7.3 currently only supports being built with ghc8107, not
ghc902.
---
 .../haskell-modules/configuration-common.nix        | 13 ++++++++++++-
 pkgs/top-level/all-packages.nix                     |  6 +++++-
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 60aaa39e8cd1..32908c4bc7fc 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -985,7 +985,18 @@ self: super: {
    optparse-applicative = self.optparse-applicative_0_15_1_0;
   }));
   ormolu = generateOptparseApplicativeCompletion "ormolu" super.ormolu;
-  stack = generateOptparseApplicativeCompletion "stack" super.stack;
+
+  # Currently only builds with GHC-8.10.7 and old aeson:
+  # https://github.com/commercialhaskell/stack/issues/5670
+  # https://github.com/commercialhaskell/stack/issues/5558
+  stack =
+    generateOptparseApplicativeCompletion "stack"
+      (super.stack.overrideScope (self: super: {
+        # pantry-0.5.2.1 requires aeson < 2.
+        aeson = self.aeson_1_5_6_0;
+        # stack-2.7.3 requires old version of pantry.
+        pantry = self.pantry_0_5_2_1;
+      }));
 
   # Too strict version bound on hashable-time.
   # Tests require newer package version.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d7f0a572f75..f906f3fc2580 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12427,7 +12427,11 @@ with pkgs;
 
   cabal-install = haskell.lib.compose.justStaticExecutables haskellPackages.cabal-install;
 
-  stack = haskell.lib.compose.justStaticExecutables haskellPackages.stack;
+  # stack doesn't build with ghc902 (Cabal-3.4) yet:
+  # https://github.com/commercialhaskell/stack/issues/5670
+  # https://github.com/commercialhaskell/stack/issues/5558
+  stack = haskell.lib.compose.justStaticExecutables haskell.packages.ghc8107.stack;
+
   hlint = haskell.lib.compose.justStaticExecutables haskellPackages.hlint;
 
   krank = haskell.lib.compose.justStaticExecutables haskellPackages.krank;
