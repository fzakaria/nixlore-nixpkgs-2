From: "Luis Chavarriaga" <luischa123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gi-gtk-declarative: unbreak
Date: Tue, 23 Mar 2021 03:20:36 +0000
Message-ID: <117314.patch.c2a60de9d9ac@nixpkgs.nixlore.dev>
In-Reply-To: <117314@nixpkgs.nixlore.dev>
References: <117314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117314/commits/c2a60de9d9acc33bdb2f5202d2bba86757a9bffa
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both gi-gtk-declarative and gi-gtk-declarative-app-simple build just fine.
But the test suites attempt to connect to the display.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 --
 pkgs/development/haskell-modules/configuration-nix.nix          | 1 +
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 54fd640abdb5..d04d89acd798 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5653,8 +5653,6 @@ broken-packages:
   - gi-gstaudio
   - gi-gstpbutils
   - gi-gsttag
-  - gi-gtk-declarative
-  - gi-gtk-declarative-app-simple
   - gi-gtkosxapplication
   - gi-gtksheet
   - gi-handy
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 492b8ac72d30..deaca9341800 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -445,6 +445,7 @@ self: super: builtins.intersectAttrs super {
 
   # requires an X11 display in test suite
   gi-gtk-declarative = dontCheck super.gi-gtk-declarative;
+  gi-gtk-declarative-app-simple = dontCheck super.gi-gtk-declarative-app-simple;
 
   # tests depend on executable
   ghcide = overrideCabal super.ghcide (drv: {
