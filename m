From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/87] top-level/release-haskell.nix: also tests writers tests
Date: Mon, 03 May 2021 21:39:31 +0000
Message-ID: <121627.patch.ea71b0aa913b@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/ea71b0aa913b5d1340b4d3a5a630cf01bd0577b1
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should show us what impact our changes have on writeHaskell.
---
 pkgs/top-level/release-haskell.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index cce010642d33..c9c16d01771e 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -79,7 +79,12 @@ let
     haskellPackages = packagePlatforms pkgs.haskellPackages;
     haskell.compiler = packagePlatforms pkgs.haskell.compiler;
 
-    tests.haskell = packagePlatforms pkgs.tests.haskell;
+    tests = let
+      testPlatforms = packagePlatforms pkgs.tests;
+    in {
+      haskell = testPlatforms.haskell;
+      writers = testPlatforms.writers;
+    };
 
     # top-level packages that depend on haskellPackages
     inherit (pkgsPlatforms)
@@ -216,6 +221,7 @@ let
       constituents = accumulateDerivations [
         # haskell specific tests
         jobs.tests.haskell
+        jobs.tests.writers # writeHaskell{,Bin}
         # important top-level packages
         jobs.cabal-install
         jobs.cabal2nix
