From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/gitea: enable local redis if configured
Date: Sat, 09 Jan 2021 11:34:07 +0000
Message-ID: <108848.patch.24ea889176e1@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848/commits/24ea889176e112d2652f1bb35c242dfffeae6482
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 9ea1de9c8eac..9508bcf662c0 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -12,6 +12,7 @@ let
   usePostgresql = cfg.database.type == "postgres";
   useRedisUnixSocket = with cfg.cache.redis; enable && network == "unix";
   useLocalMemcached = with cfg.cache.memcached; enable && cfg.cache.memcached.caches == { host = memcached.listen; port = memcached.port; };
+  useLocalRedis = with cfg.cache.redis; enable && host == redis.bind;
   useSqlite = cfg.database.type == "sqlite3";
   configFile = pkgs.writeText "app.ini" ''
     APP_NAME = ${cfg.appName}
@@ -711,11 +712,16 @@ in
       };
     };
 
-    services.redis = mkIf (useRedisUnixSocket) {
-      enable = true;
-      settings.unixsocketperm = "770";
-      unixSocket = mkDefault "/run/redis/redis.sock";
-    };
+    services.redis = mkMerge [
+      (mkIf (useRedisUnixSocket) {
+        enable = true;
+        settings.unixsocketperm = "770";
+        unixSocket = mkDefault "/run/redis/redis.sock";
+      })
+      (mkIf (useLocalRedis) {
+        enable = true;
+      })
+    ];
 
     services.memcached = mkIf (useLocalMemcached) {
       enable = true;
