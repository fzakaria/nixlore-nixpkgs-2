From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discourse: fix build and warnings
Date: Wed, 16 Feb 2022 00:58:24 +0000
Message-ID: <160242.patch.6c58dd3afdda@nixpkgs.nixlore.dev>
In-Reply-To: <160242@nixpkgs.nixlore.dev>
References: <160242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160242/commits/6c58dd3afdda5ffa88f54dfd7857b3ca20e15dcb
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/discourse/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 5f3265ca4ca4..3f66841021a3 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -4,7 +4,7 @@
 , ruby, replace, gzip, gnutar, git, cacert, util-linux, gawk, nettools
 , imagemagick, optipng, pngquant, libjpeg, jpegoptim, gifsicle, jhead
 , libpsl, redis, postgresql, which, brotli, procps, rsync, icu
-, nodePackages, nodejs-16_x
+, nodePackages, nodejs-16_x, oxipng
 
 , plugins ? []
 }@args:
@@ -166,8 +166,13 @@ let
       redis
       nodePackages.uglify-js
       nodePackages.terser
+      oxipng
     ];
 
+    # Without this set we get this error message:
+    # > Error running ember build
+    EMBER_CLI_PROD_ASSETS = 0;
+
     patches = [
       # Use the Ruby API version in the plugin gem path, to match the
       # one constructed by bundlerEnv
@@ -309,7 +314,7 @@ let
     };
 
     passthru = {
-      inherit rubyEnv runtimeEnv runtimeDeps rake mkDiscoursePlugin;
+      inherit rubyEnv runtimeEnv runtimeDeps rake mkDiscoursePlugin assets;
       enabledPlugins = plugins;
       plugins = callPackage ./plugins/all-plugins.nix { inherit mkDiscoursePlugin; };
       ruby = rubyEnv.wrappedRuby;
