From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/gitea: add test for redis over TCP
Date: Sat, 09 Jan 2021 11:34:09 +0000
Message-ID: <108848.patch.eef2985868ed@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848/commits/eef2985868ed9b29c6a083a55fa4c75d144c0b1b
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitea.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 90e11fecd0b7..ec0008b2e35f 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -8,9 +8,9 @@ with pkgs.lib;
 
 let
   supportedDbTypes = [ "mysql" "postgres" "sqlite3" ];
-  supportedCacheTypes = [ "memory" "redis" "memcache" ];
-  makeGiteaTest = type: cache: nameValuePair "${type}${if (cache != null) then "-${cache}" else ""} " (makeTest {
-    name = "gitea-${type}";
+  supportedCacheTypes = [ "redis" "memcached" "memory" ];
+  makeGiteaTest = name: db: cacheOptions: nameValuePair name (makeTest {
+    name = "gitea-${name}";
     meta.maintainers = with maintainers; [ aanderse kolaente ma27 ];
 
     nodes = {
@@ -18,9 +18,9 @@ let
         virtualisation.memorySize = 2048;
         services.gitea = {
           enable = true;
-          database = { inherit type; };
+          database.type = db;
           disableRegistration = true;
-          cache = { ${cache}.enable = true; };
+          cache = cacheOptions;
         };
         environment.systemPackages = [ pkgs.gitea pkgs.jq ];
         services.openssh.enable = true;
@@ -108,4 +108,16 @@ let
     '';
   });
 in
-  listToAttrs ((map (db: makeGiteaTest db null) supportedDbTypes) ++ (map (cache: makeGiteaTest "sqlite3" cache) supportedCacheTypes))
+  listToAttrs (
+    (map (db: makeGiteaTest "${db}" db { }) supportedDbTypes)
+    ++
+    (map (cache: makeGiteaTest "${cache}" "sqlite3" { "${cache}".enable = true; }) supportedCacheTypes)
+    ++ [
+      # Test with local redis over TCP
+      (makeGiteaTest "redis-tcp" "sqlite3" {
+        redis = {
+          network = "tcp";
+          host = "127.0.0.1";
+        };
+      })
+    ])
