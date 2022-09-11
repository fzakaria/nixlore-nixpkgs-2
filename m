From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/nextcloud: fix a deprecation warning in the tests using redis
Date: Sun, 11 Sep 2022 08:07:25 +0000
Message-ID: <190752.patch.281f9cdec690@nixpkgs.nixlore.dev>
In-Reply-To: <190752@nixpkgs.nixlore.dev>
References: <190752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190752/commits/281f9cdec69050aedcfe2e121ef25af8c578da07
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f72099e0cdcd90462ac92bb7d9590bf25a67c1fd)
---
 nixos/tests/nextcloud/with-postgresql-and-redis.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/nextcloud/with-postgresql-and-redis.nix b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
index 36a69fda505b..1ef848cfb121 100644
--- a/nixos/tests/nextcloud/with-postgresql-and-redis.nix
+++ b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
@@ -37,9 +37,8 @@ in {
         };
       };
 
-      services.redis = {
-        enable = true;
-      };
+      services.redis.servers."nextcloud".enable = true;
+      services.redis.servers."nextcloud".port = 6379;
 
       systemd.services.nextcloud-setup= {
         requires = ["postgresql.service"];
