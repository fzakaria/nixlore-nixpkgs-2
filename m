From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nextcloud-notify_push: nixfmt
Date: Mon, 24 Jul 2023 08:08:04 +0000
Message-ID: <245155.patch.bdc9b4bbf3e5@nixpkgs.nixlore.dev>
In-Reply-To: <245155@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155/commits/bdc9b4bbf3e5d8482c18a3bf3db5c7c61b9fd82d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/nextcloud-notify_push.nix        | 181 +++++++++---------
 1 file changed, 92 insertions(+), 89 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
index 472d512354b0..187dc71526ed 100644
--- a/nixos/modules/services/web-apps/nextcloud-notify_push.nix
+++ b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
@@ -12,107 +12,110 @@ let
   cfgN = config.services.nextcloud;
 in
 {
-  options.services.nextcloud.notify_push =
-    {
-      enable = lib.mkEnableOption "Notify push";
+  options.services.nextcloud.notify_push = {
+    enable = lib.mkEnableOption "Notify push";
 
-      package = lib.mkOption {
-        type = lib.types.package;
-        default = pkgs.nextcloud-notify_push;
-        defaultText = lib.literalMD "pkgs.nextcloud-notify_push";
-        description = "Which package to use for notify_push";
-      };
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.nextcloud-notify_push;
+      defaultText = lib.literalMD "pkgs.nextcloud-notify_push";
+      description = "Which package to use for notify_push";
+    };
 
-      socketPath = lib.mkOption {
-        type = lib.types.str;
-        default = "/run/nextcloud-notify_push/sock";
-        description = "Socket path to use for notify_push";
-      };
+    socketPath = lib.mkOption {
+      type = lib.types.str;
+      default = "/run/nextcloud-notify_push/sock";
+      description = "Socket path to use for notify_push";
+    };
+
+    logLevel = lib.mkOption {
+      type = lib.types.enum [
+        "error"
+        "warn"
+        "info"
+        "debug"
+        "trace"
+      ];
+      default = "error";
+      description = "Log level";
+    };
+
+    nextcloudUrl = lib.mkOption {
+      type = lib.types.str;
+      default = "http${lib.optionalString cfgN.https "s"}://${cfgN.hostName}";
+      defaultText = lib.literalExpression ''"http''${lib.optionalString config.services.nextcloud.https "s"}://''${config.services.nextcloud.hostName}"'';
+      description = "Configure the nextcloud URL notify_push tries to connect to.";
+    };
+
+    bendDomainToLocalhost = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to add an entry to `/etc/hosts` for the configured nextcloud domain to point to `localhost` and add `localhost `to nextcloud's `trusted_proxies` config option.
+
+        This is useful when nextcloud's domain is not a static IP address and when the reverse proxy cannot be bypassed because the backend connection is done via unix socket.
+      '';
+    };
 
-      logLevel = lib.mkOption {
+    database = {
+      dbtype = lib.mkOption {
         type = lib.types.enum [
-          "error"
-          "warn"
-          "info"
-          "debug"
-          "trace"
+          "sqlite"
+          "pgsql"
+          "mysql"
         ];
-        default = "error";
-        description = "Log level";
+        default = cfgN.settings.dbtype;
+        defaultText = lib.literalExpression ''
+          config.services.nextcloud.settings.dbtype
+        '';
+        description = "Database type.";
       };
-
-      nextcloudUrl = lib.mkOption {
-        type = lib.types.str;
-        default = "http${lib.optionalString cfgN.https "s"}://${cfgN.hostName}";
-        defaultText = lib.literalExpression ''"http''${lib.optionalString config.services.nextcloud.https "s"}://''${config.services.nextcloud.hostName}"'';
-        description = "Configure the nextcloud URL notify_push tries to connect to.";
+      dbname = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = cfgN.settings.dbname;
+        defaultText = lib.literalExpression ''
+          config.services.nextcloud.settings.dbname
+        '';
+        description = "Database name.";
       };
-
-      bendDomainToLocalhost = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
+      dbuser = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = cfgN.settings.dbuser;
+        defaultText = lib.literalExpression ''
+          config.services.nextcloud.settings.dbuser
+        '';
+        description = "Database user.";
+      };
+      dbhost = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = cfgN.settings.dbhost;
+        defaultText = lib.literalExpression ''
+          config.services.nextcloud.settings.dbhost
+        '';
         description = ''
-          Whether to add an entry to `/etc/hosts` for the configured nextcloud domain to point to `localhost` and add `localhost `to nextcloud's `trusted_proxies` config option.
-
-          This is useful when nextcloud's domain is not a static IP address and when the reverse proxy cannot be bypassed because the backend connection is done via unix socket.
+          Database host (+port) or socket path. Defaults to the correct unix socket
+          instead if [](#opt-services.nextcloud.database.createLocally) is true and
+          [](#opt-services.nextcloud.settings.dbtype) is either `pgsql` or
+          `mysql`.
         '';
       };
-
-      database = {
-        dbtype = lib.mkOption {
-          type = lib.types.enum [ "sqlite" "pgsql" "mysql" ];
-          default = cfgN.settings.dbtype;
-          defaultText = lib.literalExpression ''
-            config.services.nextcloud.settings.dbtype
-          '';
-          description = "Database type.";
-        };
-        dbname = lib.mkOption {
-          type = lib.types.nullOr lib.types.str;
-          default = cfgN.settings.dbname;
-          defaultText = lib.literalExpression ''
-            config.services.nextcloud.settings.dbname
-          '';
-          description = "Database name.";
-        };
-        dbuser = lib.mkOption {
-          type = lib.types.nullOr lib.types.str;
-          default = cfgN.settings.dbuser;
-          defaultText = lib.literalExpression ''
-            config.services.nextcloud.settings.dbuser
-          '';
-          description = "Database user.";
-        };
-        dbhost = lib.mkOption {
-          type = lib.types.nullOr lib.types.str;
-          default = cfgN.settings.dbhost;
-          defaultText = lib.literalExpression ''
-            config.services.nextcloud.settings.dbhost
-          '';
-          description = ''
-            Database host (+port) or socket path. Defaults to the correct unix socket
-            instead if [](#opt-services.nextcloud.database.createLocally) is true and
-            [](#opt-services.nextcloud.settings.dbtype) is either `pgsql` or
-            `mysql`.
-          '';
-        };
-        dbtableprefix = lib.mkOption {
-          type = lib.types.str;
-          default = cfgN.settings.dbtableprefix;
-          defaultText = lib.literalExpression ''
-            config.services.nextcloud.settings.dbtableprefix
-          '';
-          description = "Table prefix in Nextcloud database.";
-        };
-        dbpassFile = lib.mkOption {
-          type = lib.types.nullOr lib.types.str;
-          default = null;
-          description = ''
-            The full path to a file that contains the database password.
-          '';
-        };
+      dbtableprefix = lib.mkOption {
+        type = lib.types.str;
+        default = cfgN.settings.dbtableprefix;
+        defaultText = lib.literalExpression ''
+          config.services.nextcloud.settings.dbtableprefix
+        '';
+        description = "Table prefix in Nextcloud database.";
+      };
+      dbpassFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          The full path to a file that contains the database password.
+        '';
       };
     };
+  };
 
   config = lib.mkIf cfg.enable {
     systemd.services.nextcloud-notify_push = {
