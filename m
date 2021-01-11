From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/nextcloud: Conditionally enable caching PHP extensions
Date: Mon, 11 Jan 2021 17:15:50 +0000
Message-ID: <109035.patch.0ff63a3fa6f5@nixpkgs.nixlore.dev>
In-Reply-To: <109035@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035/commits/0ff63a3fa6f5a3da5bc7d85f6fe0cc5f87df94b3
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index a2d6d48fd40a..1b643bd3260a 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -8,8 +8,14 @@ let
 
   phpPackage = pkgs.php74.buildEnv {
     extensions = { enabled, all }:
-      enabled
-      ++ (with all; [ apcu redis memcached imagick ]) # Necessary for vanilla nextcloud
+      (with all;
+        enabled
+        ++ [ imagick ] # Always enabled
+        # Optionally enabled depending on caching settings
+        ++ optional cfg.caching.apcu apcu
+        ++ optional cfg.caching.redis redis
+        ++ optional cfg.caching.memcached memcached
+      )
       ++ cfg.phpExtraExtensions all; # Enabled by user
     extraConfig = toKeyValue phpOptions;
   };
