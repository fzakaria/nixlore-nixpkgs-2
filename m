From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <anders@sorby.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] nixos/minetest-server: Fix port coercion
Date: Sat, 27 Mar 2021 18:57:48 +0000
Message-ID: <117827.patch.c59f9fc199c8@nixpkgs.nixlore.dev>
In-Reply-To: <117827@nixpkgs.nixlore.dev>
References: <117827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117827/commits/c59f9fc199c8a2ac2eb470934bca3712059d0bc8
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix coercion of minetest-server port.

(cherry picked from commit a4cbbc027f557596f9c80f0fca001d468d4e547e)
---
 nixos/modules/services/games/minetest-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/minetest-server.nix b/nixos/modules/services/games/minetest-server.nix
index f52079fc1ef6..2111c970d4f2 100644
--- a/nixos/modules/services/games/minetest-server.nix
+++ b/nixos/modules/services/games/minetest-server.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg   = config.services.minetest-server;
-  flag  = val: name: if val != null then "--${name} ${val} " else "";
+  flag  = val: name: if val != null then "--${name} ${toString val} " else "";
   flags = [
     (flag cfg.gameId "gameid")
     (flag cfg.world "world")
