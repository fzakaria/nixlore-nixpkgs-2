From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixos/gitea: add option cache
Date: Sat, 09 Jan 2021 11:34:05 +0000
Message-ID: <108848.patch.7f4354836b69@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848/commits/7f4354836b69a36a2e5d10986a320b98f56b59b6
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an option that sets up the cache.
---
 nixos/modules/services/misc/gitea.nix | 127 ++++++++++++++++++++++++++
 nixos/tests/gitea.nix                 |  14 ++-
 2 files changed, 138 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 2735185ec888..9ea1de9c8eac 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -6,8 +6,12 @@ let
   cfg = config.services.gitea;
   gitea = cfg.package;
   pg = config.services.postgresql;
+  redis = config.services.redis;
+  memcached = config.services.memcached;
   useMysql = cfg.database.type == "mysql";
   usePostgresql = cfg.database.type == "postgres";
+  useRedisUnixSocket = with cfg.cache.redis; enable && network == "unix";
+  useLocalMemcached = with cfg.cache.memcached; enable && cfg.cache.memcached.caches == { host = memcached.listen; port = memcached.port; };
   useSqlite = cfg.database.type == "sqlite3";
   configFile = pkgs.writeText "app.ini" ''
     APP_NAME = ${cfg.appName}
@@ -42,6 +46,81 @@ in
         description = "Do not generate a configuration and use gitea' installation wizard instead. The first registered user will be administrator.";
       };
 
+      cache = {
+        redis = {
+          enable = mkEnableOption "Enable the redis cache";
+          network = mkOption {
+            description = "Socket type";
+            type = types.enum [ "tcp" "unix" ];
+            example = "tcp";
+            default = "unix";
+          };
+          user = mkOption {
+            description = "Redis database user";
+            type = with types; nullOr str;
+            default = null;
+            example = "macaron";
+          };
+          host = mkOption {
+            description = "Redis database host";
+            type = with types; nullOr str;
+            default = null;
+            example = "127.0.0.1";
+          };
+          port = mkOption {
+            description = "Redis database port";
+            type = with types; nullOr int;
+            default = null;
+            example = 6379;
+          };
+          database = mkOption {
+            description = "Redis database name";
+            type = types.str;
+            default = "0";
+            example = "1";
+          };
+          poolSize = mkOption {
+            description = "Redis database pool size";
+            type = types.int;
+            default = 100;
+            example = 100;
+          };
+          idleTimeout = mkOption {
+            description = "Redis database connection timeout";
+            type = types.str;
+            default = "180s";
+            example = "180s";
+          };
+        };
+        memcached = {
+          enable = mkEnableOption "Enable memcached cache";
+          caches = mkOption {
+            description = "Memcached caches";
+            type = types.listOf (types.submodule (
+              { ... }: {
+                options = {
+                  host = mkOption {
+                    description = "Memcached host";
+                    type = types.str;
+                    default = memcached.listen;
+                    example = "127.0.0.1";
+                  };
+                  port = mkOption {
+                    description = "Memcached port";
+                    type = types.int;
+                    default = memcached.port;
+                    example = 9091;
+                  };
+                };
+              }));
+              default = [ { } ];
+          };
+        };
+        memory = {
+          enable = mkEnableOption "Enable the built-in memory cache";
+        };
+      };
+
       stateDir = mkOption {
         default = "/var/lib/gitea";
         type = types.str;
@@ -320,9 +399,44 @@ in
       { assertion = cfg.database.createDatabase -> cfg.database.user == cfg.user;
         message = "services.gitea.database.user must match services.gitea.user if the database is to be automatically provisioned";
       }
+      { assertion = cfg.cache.redis.enable -> !cfg.cache.memcached.enable && !cfg.cache.memory.enable;
+        message = "Only one of services.gitea.cache.redis.enable, services.gitea.cache.memcached.enable or services.gitea.cache.memory.enable may be true";
+      }
+      { assertion = cfg.cache.memcached.enable -> !cfg.cache.memory.enable && !cfg.cache.redis.enable;
+        message = "Only one of services.gitea.cache.redis.enable, services.gitea.cache.memcached.enable or services.gitea.cache.memory.enable may be true";
+      }
+      { assertion = cfg.cache.memory.enable -> !cfg.cache.redis.enable && !cfg.cache.memcached.enable;
+        message = "Only one of services.gitea.cache.redis.enable, services.gitea.cache.memcached.enable or services.gitea.cache.memcache.enable may be true";
+      }
     ];
 
     services.gitea.settings = {
+      cache =
+        # Redis cache
+        if cfg.cache.redis.enable then with cfg.cache.redis; mkMerge [
+          {
+            ENABLE = true;
+            ADAPTER = "redis";
+          }
+          (if (network == "unix") then {
+            HOST = "network=unix,addr=${redis.unixSocket},db=${database},pool_size=${toString poolSize},idle_timeout=${idleTimeout}";
+          } else if (network == "tcp") then {
+            HOST = "redis://:${if (user != null) then "${user}@" else ""}${host}${if (port != null) then ":${toString port}" else ""}/${database}?pool_size=${poolSize}&idle_timeout=${idleTimeout}";
+          } else {
+            # See allowed values in cfg.cache.redis.network
+          })
+        ]
+
+        # Memcache
+        else if cfg.cache.memcached.enable then {
+          ENABLE = true;
+          ADAPTER = "memcache";
+          HOST = concatStringSep ";" (foreach cfg.memcached.caches (c: "${c.host}:${c.port}"));
+        } else {
+          ENABLE = true;
+          ADAPTER = "memory";
+        };
+
       database = mkMerge [
         {
           DB_TYPE = cfg.database.type;
@@ -591,9 +705,22 @@ in
         useDefaultShell = true;
         group = "gitea";
         isSystemUser = true;
+        extraGroups = mkIf (useRedisUnixSocket) [
+          "redis"
+        ];
       };
     };
 
+    services.redis = mkIf (useRedisUnixSocket) {
+      enable = true;
+      settings.unixsocketperm = "770";
+      unixSocket = mkDefault "/run/redis/redis.sock";
+    };
+
+    services.memcached = mkIf (useLocalMemcached) {
+      enable = true;
+    };
+
     users.groups.gitea = {};
 
     warnings =
diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 1fb27593f056..9f269e1ca2e8 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -8,7 +8,8 @@ with pkgs.lib;
 
 let
   supportedDbTypes = [ "mysql" "postgres" "sqlite3" ];
-  makeGiteaTest = type: nameValuePair type (makeTest {
+  supportedCacheTypes = [ "memory" "redis" "memcache" ];
+  makeGiteaTest = type: cache: nameValuePair "${type}${if (cache != null) then "-${cache}" else ""} " (makeTest {
     name = "gitea-${type}";
     meta.maintainers = with maintainers; [ aanderse kolaente ma27 ];
 
@@ -19,6 +20,14 @@ let
           enable = true;
           database = { inherit type; };
           disableRegistration = true;
+          cache = if (cache == "redis") then {
+            redis.enable = true;
+          } else if (cache == "memcache") then {
+            memcached.enable = true;
+          } else if (cache == "memory") then {
+            memory.enable = true;
+          } else {
+          };
         };
         environment.systemPackages = [ pkgs.gitea pkgs.jq ];
         services.openssh.enable = true;
@@ -106,5 +115,4 @@ let
     '';
   });
 in
-
-listToAttrs (map makeGiteaTest supportedDbTypes)
+  listToAttrs ((map (db: makeGiteaTest db null) supportedDbTypes) ++ (map (cache: makeGiteaTest "sqlite3" cache) supportedCacheTypes))
