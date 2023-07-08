From: "John D. Boy" <2187261+jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/croodle: init
Date: Sat, 08 Jul 2023 14:17:32 +0000
Message-ID: <242289.patch.47a9a4e365d1@nixpkgs.nixlore.dev>
In-Reply-To: <242289@nixpkgs.nixlore.dev>
References: <242289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242289/commits/47a9a4e365d1a8a90ae5d59e1e6d73cf8db45b4a
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/croodle.nix   | 139 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/croodle.nix              |  17 +++
 5 files changed, 160 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/croodle.nix
 create mode 100644 nixos/tests/web-apps/croodle.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index d77f63d8b124..6bf5c9638b88 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -22,6 +22,8 @@
 
 - [Apache Guacamole](https://guacamole.apache.org/), a cross-platform, clientless remote desktop gateway. Available as [services.guacamole-server](#opt-services.guacamole-server.enable) and [services.guacamole-client](#opt-services.guacamole-client.enable) services.
 
+- [Croodle](https://github.com/jelhan/croodle), a privacy-respecting web application to schedule a date or run a poll. Available as [services.croodle](#opt-services.croodle.enable).
+
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
 - `python3.pkgs.sequoia` was removed in favor of `python3.pkgs.pysequoia`. The latter package is based on upstream's dedicated repository for sequoia's Python bindings, where the Python bindings from [gitlab:sequoia-pgp/sequoia](https://gitlab.com/sequoia-pgp/sequoia) were removed long ago.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e728dcb3f192..47ef209a351e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1181,6 +1181,7 @@
   ./services/web-apps/cloudlog.nix
   ./services/web-apps/code-server.nix
   ./services/web-apps/convos.nix
+  ./services/web-apps/croodle.nix
   ./services/web-apps/dex.nix
   ./services/web-apps/discourse.nix
   ./services/web-apps/documize.nix
diff --git a/nixos/modules/services/web-apps/croodle.nix b/nixos/modules/services/web-apps/croodle.nix
new file mode 100644
index 000000000000..4d4c18ded780
--- /dev/null
+++ b/nixos/modules/services/web-apps/croodle.nix
@@ -0,0 +1,139 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.croodle;
+  group = config.services.nginx.group;
+  poolName = "croodle";
+  package = pkgs.croodle.override { inherit (cfg) dataDir debug; };
+
+in
+
+{
+  options.services.croodle = with types; {
+    enable = mkEnableOption (mdDoc "Enable Croodle");
+    dataDir = mkOption {
+      type = str;
+      default = "/var/lib/croodle";
+      description = mdDoc "Croodle data directory where polls are stored.";
+    };
+    debug = mkOption {
+      type = types.bool;
+      default = false;
+      description = mdDoc "Enable Slim debug mode.";
+    };
+    user = mkOption {
+      type = str;
+      default = "croodle";
+      description = mdDoc "User account under which Croodle runs.";
+    };
+    poolConfig = mkOption {
+      type = attrsOf (oneOf [ str int bool ]);
+      default = {
+        "pm" = "dynamic";
+        "pm.max_children" = 32;
+        "pm.start_servers" = 2;
+        "pm.min_spare_servers" = 2;
+        "pm.max_spare_servers" = 4;
+        "pm.max_requests" = 500;
+      };
+      description = mdDoc ''
+        Options for Croodle's PHP-FPM pool.
+      '';
+    };
+    virtualHost = mkOption {
+      type = nullOr str;
+      default = "localhost";
+      description = mdDoc ''
+        Name of the nginx virtualhost to setup and use. Disabled if null.
+      '';
+    };
+    enableSSL = mkOption {
+      type = types.bool;
+      default = false;
+      description = mdDoc ''
+        Enable SSL for the virtualhost.
+      '';
+    };
+    delete-outdated = {
+      enable = mkOption {
+        type = bool;
+        default = true;
+        description = mdDoc ''
+          Delete outdated polls from the data directory.
+        '';
+      };
+      interval = mkOption {
+        type = str;
+        default = "daily";
+        description = mdDoc ''
+          How often deletion of outdated polls should occur (in the format
+          described by systemd.time(7)).
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.phpfpm = {
+      pools.${poolName} = {
+        inherit (cfg) user;
+        inherit group;
+        settings =  {
+          "listen.owner" = config.services.nginx.user;
+          "listen.group" = group;
+        } // cfg.poolConfig;
+      };
+    };
+
+    services.nginx = mkIf (cfg.virtualHost != null) {
+      enable = true;
+      virtualHosts."${cfg.virtualHost}" = mkMerge [
+        {
+          root = "${package}/share/croodle";
+          locations = {
+            "~ \\.(js|css)$".extraConfig = "expires 365d;";
+            "~ \\.php(/|$)".extraConfig = ''
+              include ${config.services.nginx.package}/conf/fastcgi.conf;
+              include ${config.services.nginx.package}/conf/fastcgi_params;
+              fastcgi_split_path_info ^(.+\.php)(.+)$;
+              fastcgi_param PATH_INFO $fastcgi_path_info;
+              fastcgi_pass unix:${config.services.phpfpm.pools.${poolName}.socket};
+            '';
+          };
+        }
+        (mkIf cfg.enableSSL {
+          enableACME = true;
+          forceSSL = true;
+        })
+      ];
+    };
+
+    systemd = {
+      tmpfiles.rules = [ "d ${cfg.dataDir} 0750 ${cfg.user} ${group} -" ];
+      services.croodle-delete-outdated = {
+        description = "Delete outdated polls";
+        enable = cfg.delete-outdated.enable;
+        script = "${pkgs.php}/bin/php ${package}/share/croodle/api/cron.php";
+      };
+      timers.croodle-delete-outdated = {
+        enable = cfg.delete-outdated.enable;
+        wantedBy = [ "timers.target" ];
+        partOf = [ "croodle-delete-outdated.service" ];
+        after = [ "phpfpm-${poolName}.service" ];
+        timerConfig = {
+          OnCalendar = cfg.delete-outdated.interval;
+          Persistent = true;
+        };
+      };
+    };
+
+    users.users."${cfg.user}" = {
+      isSystemUser = true;
+      inherit group;
+    };
+  };
+
+  meta.maintainers = with maintainers; [ jboy ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1b90b3e13807..7447b272a8b8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -200,6 +200,7 @@ in {
   coturn = handleTest ./coturn.nix {};
   couchdb = handleTest ./couchdb.nix {};
   cri-o = handleTestOn ["aarch64-linux" "x86_64-linux"] ./cri-o.nix {};
+  croodle = handleTest ./web-apps/croodle.nix {};
   cups-pdf = handleTest ./cups-pdf.nix {};
   custom-ca = handleTest ./custom-ca.nix {};
   croc = handleTest ./croc.nix {};
diff --git a/nixos/tests/web-apps/croodle.nix b/nixos/tests/web-apps/croodle.nix
new file mode 100644
index 000000000000..74b4b4dc6d08
--- /dev/null
+++ b/nixos/tests/web-apps/croodle.nix
@@ -0,0 +1,17 @@
+import ../make-test-python.nix ({ pkgs, ... }: {
+  name = "croodle";
+  meta = {
+    maintainers = with pkgs.lib.maintainers; [ jboy ];
+  };
+  nodes = {
+    machine = {
+      services.croodle.enable = true;
+    };
+  };
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("phpfpm-croodle")
+    machine.wait_for_open_port(80);
+    machine.wait_until_succeeds("curl -s -L --fail http://localhost | grep 'Croodle'")
+  '';
+})
