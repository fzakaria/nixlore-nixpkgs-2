From: "Victor Nawothnig" <dminuoso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] Update pkgs/development/haskell-modules/configuration-common.nix
Date: Tue, 25 Aug 2020 11:18:00 +0000
Message-ID: <96272.patch.381f4d1aab04@nixpkgs.nixlore.dev>
In-Reply-To: <96272@nixpkgs.nixlore.dev>
References: <96272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96272/commits/381f4d1aab048162d2becdd1ecced1ac0829402a
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dennis Gosnell <cdep.illabout@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1970efca80c3..66340a8b2c1c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1331,7 +1331,7 @@ self: super: {
   monad-dijkstra = dontCheck (doJailbreak super.monad-dijkstra);
 
   libsodium = overrideCabal super.libsodium (drv: {
-    libraryToolDepends = drv.libraryToolDepends or [self.c2hs];
+    libraryToolDepends = (drv.libraryToolDepends or []) ++ [self.c2hs];
   });
 
   # https://github.com/kowainik/policeman/issues/57
