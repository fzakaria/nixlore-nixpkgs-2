From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/gitea: fixup redis-tcp test
Date: Sat, 09 Jan 2021 11:34:11 +0000
Message-ID: <108848.patch.3abd56f55829@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848/commits/3abd56f558297b2e2821e3e6a6e201cee8006d37
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 2 +-
 nixos/tests/gitea.nix                 | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 0cce72b8839f..f30f5cb1e0f9 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -422,7 +422,7 @@ in
           (if (network == "unix") then {
             HOST = "network=unix,addr=${redis.unixSocket},db=${database},pool_size=${toString poolSize},idle_timeout=${idleTimeout}";
           } else if (network == "tcp") then {
-            HOST = "redis://:${if (user != null) then "${user}@" else ""}${host}:${toString port}/${database}?pool_size=${poolSize}&idle_timeout=${idleTimeout}";
+            HOST = "redis://:${if (user != null) then "${user}@" else ""}${host}:${toString port}/${toString database}?pool_size=${toString poolSize}&idle_timeout=${idleTimeout}";
           } else {
             # See allowed values in cfg.cache.redis.network
           })
diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index c4b24f1e947e..431f9e84e34a 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -115,6 +115,9 @@ in
     ++ [
       # Test with local redis over TCP
       (makeGiteaTest "redis-tcp" "sqlite3" {
-        redis.network = "tcp";
+        redis = {
+          enable = true;
+          network = "tcp";
+        };
       })
     ])
