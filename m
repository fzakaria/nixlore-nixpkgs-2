From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/crater: init module
Date: Fri, 15 Oct 2021 23:59:35 +0000
Message-ID: <141822.patch.e04fe1426161@nixpkgs.nixlore.dev>
In-Reply-To: <141822@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822/commits/e04fe14261610bb29eec4be9bd6fd58a9311e036
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Techjar <tecknojar@gmail.com>
Co-authored-by: Aaron Andersen <aaron@fosslib.net>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/web-apps/crater.nix | 119 +++++++++++++++++++++
 pkgs/servers/web-apps/crater/default.nix   |   6 +-
 3 files changed, 124 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/crater.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df35a57d047f..8edd1731d0dc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -967,6 +967,7 @@
   ./services/web-apps/bookstack.nix
   ./services/web-apps/calibre-web.nix
   ./services/web-apps/convos.nix
+  ./services/web-apps/crater.nix
   ./services/web-apps/cryptpad.nix
   ./services/web-apps/dex.nix
   ./services/web-apps/discourse.nix
diff --git a/nixos/modules/services/web-apps/crater.nix b/nixos/modules/services/web-apps/crater.nix
new file mode 100644
index 000000000000..b2bca40fb4cc
--- /dev/null
+++ b/nixos/modules/services/web-apps/crater.nix
@@ -0,0 +1,119 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib) mkDefault mkEnableOption mkIf mkOption types;
+
+  cfg = config.services.crater;
+  fpm = config.services.phpfpm.pools.crater;
+  package = pkgs.crater.override { dataDir = cfg.dataDir; };
+in
+{
+  options.services.crater = {
+
+    enable = mkEnableOption "Crater";
+
+    user = mkOption {
+      default = "crater";
+      description = "User crater runs as.";
+      type = types.str;
+    };
+
+    group = mkOption {
+      default = "crater";
+      description = "Group crater runs as.";
+      type = types.str;
+    };
+
+    dataDir = mkOption {
+      default = "/var/lib/crater";
+      description = "Directory to store Crater state/data files.";
+      type = types.str;
+    };
+
+    poolConfig = mkOption {
+      type = with types; attrsOf (oneOf [ str int bool ]);
+      default = {
+        "pm" = "dynamic";
+        "pm.max_children" = 32;
+        "pm.start_servers" = 2;
+        "pm.min_spare_servers" = 2;
+        "pm.max_spare_servers" = 4;
+        "pm.max_requests" = 500;
+      };
+      description = ''
+        Options for the crater PHP pool. See the documentation on <literal>php-fpm.conf</literal>
+        for details on configuration directives.
+      '';
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    services.phpfpm.pools.crater = {
+      inherit (cfg) user group;
+
+      # copy/paste from ${crater}/docker-compose/php/uploads.ini
+      phpOptions = ''
+        file_uploads = On
+        upload_max_filesize = 64M
+        post_max_size = 64M
+      '';
+
+      settings = {
+        "listen.mode" = "0660";
+        "listen.owner" = cfg.user;
+        "listen.group" = cfg.group;
+      } // cfg.poolConfig;
+    };
+
+    services.httpd = {
+      enable = true;
+      extraModules = [ "proxy_fcgi" ];
+      virtualHosts.crater = {
+        documentRoot = "${package}/public";
+
+        extraConfig = ''
+          <Directory ${package}/public>
+            <FilesMatch "\.php$">
+              <If "-f %{REQUEST_FILENAME}">
+                SetHandler "proxy:unix:${fpm.socket}|fcgi://localhost/"
+              </If>
+            </FilesMatch>
+
+            AllowOverride all
+            Require all granted
+            Options -Indexes
+            DirectoryIndex index.php
+          </Directory>
+        '';
+      };
+    };
+
+    systemd.tmpfiles.rules = [
+      "d ${cfg.dataDir}                            0711 ${cfg.user} ${cfg.group} - -"
+      "f ${cfg.dataDir}/database.sqlite            0700 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.dataDir}/public                     0755 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.dataDir}/storage                    0711 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.dataDir}/storage/app                0711 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.dataDir}/storage/fonts              0700 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.dataDir}/storage/framework          0700 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.dataDir}/storage/framework/cache    0700 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.dataDir}/storage/framework/sessions 0700 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.dataDir}/storage/framework/views    0700 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.dataDir}/storage/logs               0700 ${cfg.user} ${cfg.group} - -"
+      "C ${cfg.dataDir}/.env                       0700 ${cfg.user} ${cfg.group} - ${package}/.env.example"
+    ];
+
+    users.users.crater = mkIf (cfg.user == "crater") {
+      isSystemUser = true;
+      group = cfg.group;
+    };
+
+    users.groups.crater = mkIf (cfg.group == "crater") {};
+
+    # grant the web server user access required to present this site
+    users.users.wwwrun.extraGroups = [ cfg.user ];
+
+  };
+}
diff --git a/pkgs/servers/web-apps/crater/default.nix b/pkgs/servers/web-apps/crater/default.nix
index 638cfdfe034f..a6cf8b7ec97e 100644
--- a/pkgs/servers/web-apps/crater/default.nix
+++ b/pkgs/servers/web-apps/crater/default.nix
@@ -10,7 +10,9 @@ stdenv.mkDerivation rec {
     # postFetch is necessary because the downloaded file does not match the
     # filename in the URL since it is a redirect. fetchzip attempts to wrongly use
     # this name.
-    postFetch = ''unzip $downloadedFile -d $out '';
+    postFetch = ''
+      unzip $downloadedFile -d $out
+    '';
   };
 
   dontBuild = true;
@@ -21,7 +23,7 @@ stdenv.mkDerivation rec {
     cp -ra crater $out
 
     # symlink mutable data into the nix store due to crater path requirements
-    rm -R $out/storage $out/.env
+    rm -r $out/storage $out/.env
     ln -s ${dataDir}/.env $out/.env
     ln -s ${dataDir}/storage $out/storage
     ln -s ${dataDir}/public/storage $out/public/storage
