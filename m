From: "Sophie Tauchert" <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: don't bind tcp socket for local redis
Date: Mon, 03 Jul 2023 16:35:39 +0000
Message-ID: <241308.patch.ad5e9d092662@nixpkgs.nixlore.dev>
In-Reply-To: <241308@nixpkgs.nixlore.dev>
References: <241308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241308/commits/ad5e9d09266273115fd0ce7bf2736d480e49a995
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 06af9d933e08..fb0a8ddd5f30 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1060,6 +1060,7 @@ in {
       services.redis.servers.nextcloud = lib.mkIf cfg.configureRedis {
         enable = true;
         user = "nextcloud";
+        port = 0;
       };
 
       services.nextcloud = lib.mkIf cfg.configureRedis {
