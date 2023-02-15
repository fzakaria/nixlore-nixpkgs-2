From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] hyper-haskell-server-with-packages: set version correctly
Date: Wed, 15 Feb 2023 15:21:52 +0000
Message-ID: <216488.patch.4ad0ac91d60d@nixpkgs.nixlore.dev>
In-Reply-To: <216488@nixpkgs.nixlore.dev>
References: <216488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216488/commits/4ad0ac91d60d7de84b97befa114b3423960de300
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An added benefit of this is that evaluating the meta set of
hyper-haskell-server-with-packages no longer depends on evaluating the
outPath of the inner ghcWithPackages invocation.
---
 pkgs/development/tools/haskell/hyper-haskell/server.nix | 7 ++++---
 pkgs/top-level/all-packages.nix                         | 1 -
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/haskell/hyper-haskell/server.nix b/pkgs/development/tools/haskell/hyper-haskell/server.nix
index ca272eb36262..1afd22a4c6e0 100644
--- a/pkgs/development/tools/haskell/hyper-haskell/server.nix
+++ b/pkgs/development/tools/haskell/hyper-haskell/server.nix
@@ -1,10 +1,11 @@
-{ stdenv, ghcWithPackages, makeWrapper, packages, lib }:
+{ stdenv, haskellPackages, makeWrapper, packages, lib }:
 
 let
-hyperHaskellEnv = ghcWithPackages (self: [ self.hyper-haskell-server ] ++ packages self);
+  hyperHaskellEnv = haskellPackages.ghc.withPackages
+    (self: [ self.hyper-haskell-server ] ++ packages self);
 in stdenv.mkDerivation {
   pname = "hyper-haskell-server-with-packages";
-  version = hyperHaskellEnv.version;
+  version = haskellPackages.hyper-haskell-server.version;
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f46e94edd40..18f0d9614749 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30197,7 +30197,6 @@ with pkgs;
   hydroxide = callPackage ../applications/networking/hydroxide { };
 
   hyper-haskell-server-with-packages = callPackage ../development/tools/haskell/hyper-haskell/server.nix {
-    inherit (haskellPackages) ghcWithPackages;
     packages = self: with self; [];
   };
 
