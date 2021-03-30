From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] services/nextcloud: better secretFile test
Date: Tue, 30 Mar 2021 18:28:05 +0000
Message-ID: <118093.patch.1c9c4a8e8077@nixpkgs.nixlore.dev>
In-Reply-To: <118093@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093/commits/1c9c4a8e807703e0414c01a1a05b45cef974e177
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is virtually identical to the declarative redis test now, except
that the config json is set manually.
---
 nixos/tests/nextcloud/with-secrets.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nextcloud/with-secrets.nix b/nixos/tests/nextcloud/with-secrets.nix
index c18c6e89cf27..3697b4b29c3c 100644
--- a/nixos/tests/nextcloud/with-secrets.nix
+++ b/nixos/tests/nextcloud/with-secrets.nix
@@ -22,7 +22,7 @@ in {
           memcached = false;
         };
         config = {
-          #dbtype = "pgsql";
+          dbtype = "pgsql";
           dbname = "nextcloud";
           dbuser = "nextcloud";
           dbhost = "/run/postgresql";
@@ -31,6 +31,7 @@ in {
             ${adminpass}
           '');
         };
+        secretFile = "/etc/nextcloud-secrets.json";
       };
 
       systemd.services.nextcloud-setup= {
@@ -40,6 +41,10 @@ in {
         ];
       };
 
+      services.redis = {
+        enable = true;
+      };
+
       services.postgresql = {
         enable = true;
         ensureDatabases = [ "nextcloud" ];
@@ -55,7 +60,17 @@ in {
       # databyse type to postgres.
       environment.etc."nextcloud-secrets.json".text = ''
         {
-          "dbtype" : "pgsql"
+          "redis": {
+            "host": "/run/redis/redis.sock",
+            "port": 0,
+            "dbindex": 0,
+            "password": "secret",
+            "timeout": 1.5
+          },
+          "memcache": {
+            "local": "\\OC\\Memcache\\Redis",
+            "locking": "\\OC\\Memcache\\Redis"
+          }
         }
       '';
     };
@@ -91,5 +106,8 @@ in {
     client.succeed(
         "${withRcloneEnv} ${diffSharedFile}"
     )
+
+    # redis cache should not be empty
+    nextcloud.fail("redis-cli KEYS * | grep -q 'empty array'")
   '';
 })
