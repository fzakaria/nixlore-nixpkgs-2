From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/redis: add option unixSocketPerm
Date: Sun, 03 Jan 2021 18:28:32 +0000
Message-ID: <108337.patch.3c79a0598284@nixpkgs.nixlore.dev>
In-Reply-To: <108337@nixpkgs.nixlore.dev>
References: <108337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108337/commits/3c79a05982848283991c1b1669d5c5713ba1bd17
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/redis.nix | 13 ++++++++++++-
 nixos/tests/redis.nix                      | 12 ++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 3bca4ae57cf0..d26ab13a5a60 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -11,7 +11,7 @@ let
     port ${toString cfg.port}
     ${condOption "bind" cfg.bind}
     ${condOption "unixsocket" cfg.unixSocket}
-    unixsocketperm 770
+    ${condOption "unixsocketperm" cfg.unixSocketPerm}
     daemonize no
     supervised systemd
     loglevel ${cfg.logLevel}
@@ -103,6 +103,17 @@ in
         example = "/run/redis/redis.sock";
       };
 
+      unixSocketPerm = mkOption {
+        type = with types; nullOr int;
+        default = null;
+        description = ''
+          The permissions of the socket to bind to.
+
+          See <link xlink:href="https://raw.githubusercontent.com/redis/redis/${cfg.package.version}/redis.conf" />.
+        '';
+        example = 700;
+      };
+
       logLevel = mkOption {
         type = types.str;
         default = "notice"; # debug, verbose, notice, warning
diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
index 4b837f5286d6..93421386139c 100644
--- a/nixos/tests/redis.nix
+++ b/nixos/tests/redis.nix
@@ -15,6 +15,17 @@ in
       {
         services.redis.enable = true;
         services.redis.unixSocket = redisSocket;
+        services.redis.unixSocketPerm = 770;
+
+        users.users."member" = {
+          createHome = false;
+          description = "Test user that is a member of the redis group";
+          extraGroups = [
+            "redis"
+          ];
+          group = "users";
+          shell = "/bin/sh";
+        };
       };
   };
 
@@ -30,6 +41,7 @@ in
     machine.succeed(
         'owner="$(stat -c \'%U:%G\' ${redisSocket})" && test "$owner" = "redis:redis"'
     )
+    machine.succeed('su member -c "redis-cli ping | grep PONG"')
 
     machine.succeed("redis-cli ping | grep PONG")
     machine.succeed("redis-cli -s ${redisSocket} ping | grep PONG")
