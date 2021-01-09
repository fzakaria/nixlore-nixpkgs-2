From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/gitea: update option cache.memory
Date: Sat, 09 Jan 2021 11:34:14 +0000
Message-ID: <108848.patch.f7be0e2a80e0@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848/commits/f7be0e2a80e077d7ce65ff65bae12eb8bf13ddfc
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses gitea's default cache settings or the settings provided in the
configuration.
---
 nixos/modules/services/misc/gitea.nix | 7 ++++++-
 nixos/tests/gitea.nix                 | 5 +++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index f474cd75d949..eedc26bdeb86 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -433,9 +433,14 @@ in
           ENABLE = true;
           ADAPTER = "memcache";
           HOST = builtins.concatStringsSep ";" (lists.forEach cfg.cache.memcached.caches (c: "${c.host}:${toString c.port}"));
-        } else {
+
+        # Memory cache
+        } else if cfg.cache.memory.enable then {
           ENABLE = true;
           ADAPTER = "memory";
+
+        # Use gitea's default or users's settings for backwards compatibility
+        } else {
         };
 
       database = mkMerge [
diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 431f9e84e34a..6190d8e683ad 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -109,9 +109,14 @@ let
   });
 in
   listToAttrs (
+    # Test all supported database types
     (map (db: makeGiteaTest "${db}" db { }) supportedDbTypes)
     ++
+    # Test all supported cache types
     (map (cache: makeGiteaTest "${cache}" "sqlite3" { "${cache}".enable = true; }) supportedCacheTypes)
+    ++
+    # Test with gitea's default cache settings
+    [(makeGiteaTest "default-cache" "sqlite3" {})]
     ++ [
       # Test with local redis over TCP
       (makeGiteaTest "redis-tcp" "sqlite3" {
