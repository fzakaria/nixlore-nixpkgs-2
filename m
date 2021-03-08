From: "Benjamin Koch" <bbbsnowball@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/nextcloud: Rename option to services.nextcloud.disableImagemagick
Date: Mon, 08 Mar 2021 00:16:42 +0000
Message-ID: <115372.patch.6e6f5f09234d@nixpkgs.nixlore.dev>
In-Reply-To: <115372@nixpkgs.nixlore.dev>
References: <115372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115372/commits/6e6f5f09234d3744eb87c92b95f4a795867676f9
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... as was suggested in the related issue
---
 nixos/modules/services/web-apps/nextcloud.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 28524df078c5..9a541aba6e43 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -10,7 +10,7 @@ let
     extensions = { enabled, all }:
       (with all;
         enabled
-        ++ optional cfg.imagemagick imagick
+        ++ optional (!cfg.disableImagemagick) imagick
         # Optionally enabled depending on caching settings
         ++ optional cfg.caching.apcu apcu
         ++ optional cfg.caching.redis redis
@@ -303,13 +303,13 @@ in {
       };
     };
 
-    imagemagick = mkOption {
+    disableImagemagick = mkOption {
       type = types.bool;
-      default = true;
+      default = false;
       description = ''
-        Whether to load the ImageMagick module into PHP.
+        Whether to not load the ImageMagick module into PHP.
         This is used by the theming app and for generating previews of certain images (e.g. SVG and HEIF).
-        You may want to disable this for increased security. In that case, previews will still be available
+        You may want to disable it for increased security. In that case, previews will still be available
         for some images (e.g. JPEG and PNG).
         See https://github.com/nextcloud/server/issues/13099
       '';
