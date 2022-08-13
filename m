From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nextcloud: Update redis configuration
Date: Sat, 13 Aug 2022 10:20:24 +0000
Message-ID: <186421.patch.ad0aaf1a2d70@nixpkgs.nixlore.dev>
In-Reply-To: <186421@nixpkgs.nixlore.dev>
References: <186421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186421/commits/ad0aaf1a2d70fab5d1bfa8a132f70f6cf818c650
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This resolves the `services.redis.enable has been renamed to
services.redis.servers..enable` warning.
---
 nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix | 2 +-
 nixos/tests/nextcloud/with-postgresql-and-redis.nix          | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
index fda05bacb4fe..69ef3c6a4481 100644
--- a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
+++ b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
@@ -47,7 +47,7 @@ in {
         };
       };
 
-      services.redis = {
+      services.redis.servers.nextcloud = {
         enable = true;
       };
 
diff --git a/nixos/tests/nextcloud/with-postgresql-and-redis.nix b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
index 36a69fda505b..3b56a1f9fdc8 100644
--- a/nixos/tests/nextcloud/with-postgresql-and-redis.nix
+++ b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
@@ -37,8 +37,9 @@ in {
         };
       };
 
-      services.redis = {
+      services.redis.servers.nextcloud = {
         enable = true;
+        port = 6379;
       };
 
       systemd.services.nextcloud-setup= {
