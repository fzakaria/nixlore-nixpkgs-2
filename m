From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/discourse: update redis usage
Date: Wed, 16 Feb 2022 19:23:21 +0000
Message-ID: <160358.patch.2b5d57687824@nixpkgs.nixlore.dev>
In-Reply-To: <160358@nixpkgs.nixlore.dev>
References: <160358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160358/commits/2b5d57687824d3b7e3bdd94920d0c3d72ac1e182
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/discourse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
index 2c2911aada3f..de7ad9e6c2df 100644
--- a/nixos/modules/services/web-apps/discourse.nix
+++ b/nixos/modules/services/web-apps/discourse.nix
@@ -655,7 +655,7 @@ in
       long_polling_interval = null;
     };
 
-    services.redis.enable = lib.mkDefault (cfg.redis.host == "localhost");
+    services.redis.servers.discourse.enable = lib.mkDefault (cfg.redis.host == "localhost");
 
     services.postgresql = lib.mkIf databaseActuallyCreateLocally {
       enable = true;
