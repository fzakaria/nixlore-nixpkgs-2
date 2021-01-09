From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/gitea: fix cache.memcached.enable
Date: Sat, 09 Jan 2021 11:34:08 +0000
Message-ID: <108848.patch.841159f7071a@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848/commits/841159f7071a30378413515663757ca91d2a92de
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 9508bcf662c0..1cf67a9bb39e 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -432,7 +432,7 @@ in
         else if cfg.cache.memcached.enable then {
           ENABLE = true;
           ADAPTER = "memcache";
-          HOST = concatStringSep ";" (foreach cfg.memcached.caches (c: "${c.host}:${c.port}"));
+          HOST = builtins.concatStringsSep ";" (lists.forEach cfg.cache.memcached.caches (c: "${c.host}:${toString c.port}"));
         } else {
           ENABLE = true;
           ADAPTER = "memory";
