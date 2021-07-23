From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: make `poolSettings` properly overridable
Date: Fri, 23 Jul 2021 15:37:09 +0000
Message-ID: <131248.patch.dc3749d52952@nixpkgs.nixlore.dev>
In-Reply-To: <131248@nixpkgs.nixlore.dev>
References: <131248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131248/commits/dc3749d5295277bb3c4f4f43fe178b9314096eb6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `services.nextcloud.poolSettings`-setting doesn't have much
value since setting a custom value discards all default-settings since the
entire default-attrset has the priority of an option-default.

Now all phpfpm-settings declared by this module are set using `mkDefault`,
so a user can override a single value with

    services.nextcloud.poolSettings."pm.max_children" = 23;

Even though `poolSettings` doesn't have an actual default anymore, it
renders the phpfpm-settings as `defaultText` to have them documented in
the manual.
---
 nixos/modules/services/web-apps/nextcloud.nix | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 111b31734696..904b0634d29d 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -46,6 +46,15 @@ let
       occ "$@"
   '';
 
+  phpfpmDefaults = {
+    "pm" = "dynamic";
+    "pm.max_children" = "32";
+    "pm.start_servers" = "2";
+    "pm.min_spare_servers" = "2";
+    "pm.max_spare_servers" = "4";
+    "pm.max_requests" = "500";
+  };
+
   inherit (config.system) stateVersion;
 
 in {
@@ -161,16 +170,12 @@ in {
 
     poolSettings = mkOption {
       type = with types; attrsOf (oneOf [ str int bool ]);
-      default = {
-        "pm" = "dynamic";
-        "pm.max_children" = "32";
-        "pm.start_servers" = "2";
-        "pm.min_spare_servers" = "2";
-        "pm.max_spare_servers" = "4";
-        "pm.max_requests" = "500";
-      };
+      defaultText = generators.toPretty {} phpfpmDefaults;
+      default = {};
       description = ''
         Options for nextcloud's PHP pool. See the documentation on <literal>php-fpm.conf</literal> for details on configuration directives.
+
+        Additional settings will be merged together with the default-values.
       '';
     };
 
@@ -587,6 +592,12 @@ in {
         };
       };
 
+      services.nextcloud.poolSettings = mapAttrs (const mkDefault)
+        (phpfpmDefaults // {
+          "listen.owner" = config.services.nginx.user;
+          "listen.group" = config.services.nginx.group;
+        });
+
       services.phpfpm = {
         pools.nextcloud = {
           user = "nextcloud";
@@ -596,10 +607,7 @@ in {
             NEXTCLOUD_CONFIG_DIR = "${cfg.home}/config";
             PATH = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
           };
-          settings = mapAttrs (name: mkDefault) {
-            "listen.owner" = config.services.nginx.user;
-            "listen.group" = config.services.nginx.group;
-          } // cfg.poolSettings;
+          settings = cfg.poolSettings;
           extraConfig = cfg.poolConfig;
         };
       };
