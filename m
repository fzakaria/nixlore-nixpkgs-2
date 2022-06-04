From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nitter: use global redis
Date: Sat, 04 Jun 2022 15:22:38 +0000
Message-ID: <176258.patch.95e75120466f@nixpkgs.nixlore.dev>
In-Reply-To: <176258@nixpkgs.nixlore.dev>
References: <176258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176258/commits/95e75120466fd98cb4bb6e8ae2c9df38fc9fd428
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nitter.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
index 5bf0e6bc0089..7d5f46f08533 100644
--- a/nixos/modules/services/misc/nitter.nix
+++ b/nixos/modules/services/misc/nitter.nix
@@ -347,9 +347,8 @@ in
         };
     };
 
-    services.redis = lib.mkIf (cfg.redisCreateLocally) {
-      enable = true;
-    };
+    # Use global redis server rather than per-application instance
+    services.redis.servers."".enable = lib.mkIf (cfg.redisCreateLocally) true;
 
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.server.port ];
