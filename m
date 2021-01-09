From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/gitea: change defaults of cache.redis.port and cache.redis.host
Date: Sat, 09 Jan 2021 11:34:10 +0000
Message-ID: <108848.patch.def05f1b6f11@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848/commits/def05f1b6f11a65bac3be2b0b34e4ce406a60d49
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 10 +++++-----
 nixos/tests/gitea.nix                 |  5 +----
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 1cf67a9bb39e..0cce72b8839f 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -12,7 +12,7 @@ let
   usePostgresql = cfg.database.type == "postgres";
   useRedisUnixSocket = with cfg.cache.redis; enable && network == "unix";
   useLocalMemcached = with cfg.cache.memcached; enable && cfg.cache.memcached.caches == { host = memcached.listen; port = memcached.port; };
-  useLocalRedis = with cfg.cache.redis; enable && host == redis.bind;
+  useLocalRedis = with cfg.cache.redis; enable && network == "tcp" && host == redis.bind && port == redis.port;
   useSqlite = cfg.database.type == "sqlite3";
   configFile = pkgs.writeText "app.ini" ''
     APP_NAME = ${cfg.appName}
@@ -65,13 +65,13 @@ in
           host = mkOption {
             description = "Redis database host";
             type = with types; nullOr str;
-            default = null;
+            default = redis.bind;
             example = "127.0.0.1";
           };
           port = mkOption {
             description = "Redis database port";
-            type = with types; nullOr int;
-            default = null;
+            type = with types; int;
+            default = redis.port;
             example = 6379;
           };
           database = mkOption {
@@ -422,7 +422,7 @@ in
           (if (network == "unix") then {
             HOST = "network=unix,addr=${redis.unixSocket},db=${database},pool_size=${toString poolSize},idle_timeout=${idleTimeout}";
           } else if (network == "tcp") then {
-            HOST = "redis://:${if (user != null) then "${user}@" else ""}${host}${if (port != null) then ":${toString port}" else ""}/${database}?pool_size=${poolSize}&idle_timeout=${idleTimeout}";
+            HOST = "redis://:${if (user != null) then "${user}@" else ""}${host}:${toString port}/${database}?pool_size=${poolSize}&idle_timeout=${idleTimeout}";
           } else {
             # See allowed values in cfg.cache.redis.network
           })
diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index ec0008b2e35f..c4b24f1e947e 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -115,9 +115,6 @@ in
     ++ [
       # Test with local redis over TCP
       (makeGiteaTest "redis-tcp" "sqlite3" {
-        redis = {
-          network = "tcp";
-          host = "127.0.0.1";
-        };
+        redis.network = "tcp";
       })
     ])
