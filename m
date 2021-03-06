From: "Jarrod Pas" <jarrod@jarrodpas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.lol, haskellPackages.lol-apps, haskellPackages.lol-cpp: unbreak build
Date: Sat, 06 Mar 2021 06:57:15 +0000
Message-ID: <115233.patch.2a37f5fbc941@nixpkgs.nixlore.dev>
In-Reply-To: <115233@nixpkgs.nixlore.dev>
References: <115233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115233/commits/2a37f5fbc9419fc2626435227470a851441c9d3c
X-GitHub-Login: jpas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix | 4 ++++
 pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix | 5 +++++
 .../haskell-modules/configuration-hackage2nix.yaml           | 3 ---
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
index bcce0bb897c5..1a4364b126f1 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
@@ -106,4 +106,8 @@ self: super: {
   # https://github.com/haskellari/time-compat/issues/23
   time-compat = dontCheck super.time-compat;
 
+  # Builds only with ghc-8.10.x due to dependency on singleton-2.7
+  lol = markBroken super.lol;
+  lol-apps = markBroken super.lol-apps;
+  lol-cpp = markBroken super.lol-cpp;
 }
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
index e6e0f690fe79..7f78525eded6 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
@@ -129,4 +129,9 @@ self: super: {
 
   # vector 0.12.2 indroduced doctest checks that don‘t work on older compilers
   vector = dontCheck super.vector;
+
+  # Builds only with ghc-8.10.x due to dependency on singleton-2.7
+  lol = markBroken super.lol;
+  lol-apps = markBroken super.lol-apps;
+  lol-cpp = markBroken super.lol-cpp;
 }
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index ca8b927cc174..c4cc54686f57 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -7773,11 +7773,8 @@ broken-packages:
   - lojbanParser
   - lojbanXiragan
   - lojysamban
-  - lol
-  - lol-apps
   - lol-benches
   - lol-calculus
-  - lol-cpp
   - lol-repa
   - lol-tests
   - lol-typing
