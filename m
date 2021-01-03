From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/redis: change unix socket permissions
Date: Sun, 03 Jan 2021 18:28:31 +0000
Message-ID: <108337.patch.5ead42fa19df@nixpkgs.nixlore.dev>
In-Reply-To: <108337@nixpkgs.nixlore.dev>
References: <108337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108337/commits/5ead42fa19dffe908553f72fffe594b1c29c7671
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the redis unix socket accessible to the `redis` group. This group
was added in #90027.
---
 nixos/modules/services/databases/redis.nix |  1 +
 nixos/tests/redis.nix                      | 19 ++++++++++++++++---
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 6b8853ae390b..3bca4ae57cf0 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -11,6 +11,7 @@ let
     port ${toString cfg.port}
     ${condOption "bind" cfg.bind}
     ${condOption "unixsocket" cfg.unixSocket}
+    unixsocketperm 770
     daemonize no
     supervised systemd
     loglevel ${cfg.logLevel}
diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
index 529965d7acde..4b837f5286d6 100644
--- a/nixos/tests/redis.nix
+++ b/nixos/tests/redis.nix
@@ -1,4 +1,8 @@
-import ./make-test-python.nix ({ pkgs, ...} : {
+import ./make-test-python.nix ({ pkgs, ... }:
+let
+  redisSocket = "/run/redis/redis.sock";
+in
+{
   name = "redis";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ flokli ];
@@ -10,7 +14,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
 
       {
         services.redis.enable = true;
-        services.redis.unixSocket = "/run/redis/redis.sock";
+        services.redis.unixSocket = redisSocket;
       };
   };
 
@@ -18,7 +22,16 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     start_all()
     machine.wait_for_unit("redis")
     machine.wait_for_open_port("6379")
+
+    # Test that the unix socket is accessible to the redis group
+    machine.succeed(
+        'perms="$(stat -c \'%a\' ${redisSocket})" && test "$perms" -eq 770'
+    )
+    machine.succeed(
+        'owner="$(stat -c \'%U:%G\' ${redisSocket})" && test "$owner" = "redis:redis"'
+    )
+
     machine.succeed("redis-cli ping | grep PONG")
-    machine.succeed("redis-cli -s /run/redis/redis.sock ping | grep PONG")
+    machine.succeed("redis-cli -s ${redisSocket} ping | grep PONG")
   '';
 })
