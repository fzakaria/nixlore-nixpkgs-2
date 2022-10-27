From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] haskellPackages.implicit-hie: Remove assertion to fix eval on ghc 9.4
Date: Thu, 27 Oct 2022 19:50:24 +0000
Message-ID: <198127.patch.ed531547ffbd@nixpkgs.nixlore.dev>
In-Reply-To: <198127@nixpkgs.nixlore.dev>
References: <198127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198127/commits/ed531547ffbd66342f6c6224191046e54577bcbc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cabal-syntax is a core package from 9.4 on, so self.Cabal-syntax is then null.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c8ef4f5e97ad..7e0c06cd8115 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1604,7 +1604,7 @@ self: super: {
   hls-refactor-plugin = dontCheck super.hls-refactor-plugin;
 
   # 2022-10-27: implicit-hie 0.1.3.0 needs a newer version of Cabal-syntax.
-  implicit-hie = assert self.Cabal-syntax.version == "3.6.0.0"; super.implicit-hie.override {
+  implicit-hie = super.implicit-hie.override {
     Cabal-syntax = self.Cabal-syntax_3_8_1_0;
   };
 
