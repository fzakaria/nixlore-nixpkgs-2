From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rainloop: add service
Date: Sun, 06 Sep 2020 03:13:52 +0000
Message-ID: <97272.patch.4469fa8643de@nixpkgs.nixlore.dev>
In-Reply-To: <97272@nixpkgs.nixlore.dev>
References: <97272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97272/commits/4469fa8643de6a2257bb32368d7dc47aed3eddb2
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/mail/rainloop.nix | 136 +++++++++++++++++++++++
 2 files changed, 137 insertions(+)
 create mode 100644 nixos/modules/services/mail/rainloop.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 03127cf9adf7..6485de161517 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -410,6 +410,7 @@
   ./services/mail/postsrsd.nix
   ./services/mail/postgrey.nix
   ./services/mail/spamassassin.nix
+  ./services/mail/rainloop.nix
   ./services/mail/rspamd.nix
   ./services/mail/rss2email.nix
   ./services/mail/roundcube.nix
diff --git a/nixos/modules/services/mail/rainloop.nix b/nixos/modules/services/mail/rainloop.nix
new file mode 100644
index 000000000000..65910b43869b
--- /dev/null
+++ b/nixos/modules/services/mail/rainloop.nix
@@ -0,0 +1,136 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.rainloop;
+  instance = name: { package, php-package, user, group, vhost, location, ... }: let
+    user-name = if user == null then "rainloop-${name}" else user;
+    location' = if lib.hasPrefix "/" location then location else "/${location}";
+    location'' = if lib.hasSuffix "/" location' then location' else "${location'}/";
+
+  in {
+    users = {
+      ${if user != null then null else user-name} = {
+        isSystemUser = true;
+        description = "Rainloop user for ${name}";
+        createHome = true;
+        home = "/var/lib/rainloop/${name}";
+      };
+    };
+
+    pools."rainloop-${name}" = {
+      user = user-name;
+      group = group;
+      settings = {
+        "env[RAINLOOP_DATA_DIR]" = config.users.users.${user-name}.home;
+        "listen.owner" = user-name;
+        "listen.group" = group;
+        "pm" = "dynamic";
+        "pm.max_children" = 32;
+        "pm.max_requests" = 500;
+        "pm.start_servers" = 2;
+        "pm.min_spare_servers" = 2;
+        "pm.max_spare_servers" = 5;
+        "php_admin_value[error_log]" = "stderr";
+        "php_admin_flag[log_errors]" = true;
+        "catch_workers_output" = true;
+      };
+      phpEnv."PATH" = lib.makeBinPath [ php-package ];
+      phpOptions = ''
+        upload_max_filesize = 40m
+        post_max_size = 49M
+      '';
+    };
+
+    vhosts.${vhost} = {
+      extraConfig = "client_max_body_size 50m;";
+      locations.${location''} = {
+        alias = "${package}/";
+        index = "index.php";
+        extraConfig = ''
+          location ~ \.php$ {
+            include       ${pkgs.nginx}/conf/fastcgi.conf;
+            fastcgi_param SCRIPT_FILENAME $request_filename;
+            fastcgi_param SCRIPT_NAME /$1;
+            fastcgi_param DOCUMENT_URI /$1;
+            fastcgi_pass  unix:${config.services.phpfpm.pools."rainloop-${name}".socket};
+          }
+        '';
+      };
+    };
+  };
+in
+{
+  options.services.rainloop = mkOption {
+    default = { };
+    description = ''
+      Named instances of the Rainloop webmail client to run.
+    '';
+    type = types.attrsOf (types.submodule {
+      options = {
+        package = mkOption {
+          default = pkgs.rainloop-community;
+          defaultText = "pkgs.rainloop-community";
+          type = types.package;
+          description = ''
+            Rainloop package to use.
+          '';
+        };
+
+        php-package = mkOption {
+          default = pkgs.php;
+          defaultText = "pkgs.php";
+          type = types.package;
+          description = ''
+            PHP package to use.
+          '';
+        };
+
+        user = mkOption {
+          default = null;
+          type = types.nullOr types.str;
+          description = ''
+            Name of the user to run as.  Pass `null` to create a new
+            dedicated user named `rainloop-<instance name>` with home
+            under `/var/lib/rainloop`.
+          '';
+        };
+
+        group = mkOption {
+          default = "nginx";
+          type = types.str;
+          description = ''
+            Name of the group to run as.
+          '';
+        };
+
+        vhost = mkOption {
+          default = null;
+          type = types.nullOr types.str;
+          description = ''
+            Name of the nginx virtual host on which to expose Rainloop.
+            Pass `null` to disable nginx integration.
+          '';
+        };
+
+        location = mkOption {
+          default = "/";
+          type = types.str;
+          description = ''
+            HTTP location at which Rainloop will be exposed.
+          '';
+        };
+      };
+    });
+  };
+
+  config = let
+    c = mapAttrsToList instance cfg;
+    vhosts = catAttrs "vhosts" c;
+  in mkIf (cfg != { }) {
+    systemd.tmpfiles.rules = [ "d /var/lib/rainloop 0755 root root - -" ];
+    users.users = mkMerge (catAttrs "users" c);
+    services.phpfpm.pools = mkMerge (catAttrs "pools" c);
+    services.nginx.enable = builtins.length vhosts > 0;
+    services.nginx.virtualHosts = mkMerge vhosts;
+  };
+}
