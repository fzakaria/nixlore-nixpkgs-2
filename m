From: "jill" <oatmealine@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/terraria: fix failed assertion
Date: Wed, 03 Aug 2022 03:07:14 +0000
Message-ID: <184938.patch.8f6c4f41583f@nixpkgs.nixlore.dev>
In-Reply-To: <184938@nixpkgs.nixlore.dev>
References: <184938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184938/commits/8f6c4f41583f13a11b2b55d4084cd28814d487be
X-GitHub-Login: oatmealine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As proposed by the failed assertion error message, the group-member relation is now specified in the user rather than the group.
---
 nixos/modules/services/games/terraria.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
index cd1bb7d819dc..5227265deb1a 100644
--- a/nixos/modules/services/games/terraria.nix
+++ b/nixos/modules/services/games/terraria.nix
@@ -134,11 +134,11 @@ in
       home        = cfg.dataDir;
       createHome  = true;
       uid         = config.ids.uids.terraria;
+      group       = "terraria";
     };
 
     users.groups.terraria = {
       gid = config.ids.gids.terraria;
-      members = [ "terraria" ];
     };
 
     systemd.services.terraria = {
