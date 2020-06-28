From: "ngerstle" <ngerstle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keycloak: init module
Date: Sun, 28 Jun 2020 18:07:22 +0000
Message-ID: <91734.patch.210b0238e853@nixpkgs.nixlore.dev>
In-Reply-To: <91734@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734/commits/210b0238e85386bb5cbe6a40c84b0279301592ee
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/services/web-apps/keycloak.nix | 72 ++++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/keycloak.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f361163ca631..777bb20fc43b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -847,6 +847,7 @@
   ./services/web-apps/icingaweb2/module-monitoring.nix
   ./services/web-apps/ihatemoney
   ./services/web-apps/jirafeau.nix
+  ./services/web-apps/keycloak.nix
   ./services/web-apps/limesurvey.nix
   ./services/web-apps/mattermost.nix
   ./services/web-apps/mediawiki.nix
diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
new file mode 100644
index 000000000000..d0084841cb87
--- /dev/null
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -0,0 +1,72 @@
+{ pkgs, lib, config, ... }:
+
+with lib;
+let
+  cfg = config.services.keycloak;
+in
+{
+  options = {
+    services.keycloak = {
+      enable = mkEnableOption "Keycloak identity and access server";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.keycloak;
+        defaultText = "pkgs.keycloak";
+        example = literalExample "pkgs.keycloak";
+        description = "Package that should be used for keycloak";
+      };
+
+      jbossBaseDir = mkOption {
+        type = types.str;
+        default = "/var/lib/keycloak";
+        description = ''
+          The location keycloak (and underlying JBoss/Wildfly) information
+          (configuration, logs, data) is stored.
+        '';
+      };
+
+      user = mkOption {
+        type = types.str;
+        description = "The user to run keycloak as.";
+        default = "keycloak";
+      };
+
+      group = mkOption {
+        type = types.str;
+        description = "The group to run keycloak as.";
+        default = "keycloak";
+      };
+
+      extraFlags = mkOption {
+        description = "Extra flags to pass to the keycloak (standalone.sh) command.";
+        default = [];
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.keycloak-server = {
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      description = "Keycloak Open Source Identity and Access Management Server";
+
+      environment = {
+        JBOSS_BASE_DIR = jbossBaseDir;
+      };
+
+      serviceConfig = {
+        User = "${cfg.user}";
+        Group = "${cfg.group}";
+        TimeoutStartSec = 60;
+        TimeoutStopSec = 60;
+        Restart = "always";
+        ExecStart = concatStringsSep " \\\n " (
+          [
+            "${cfg.package}/bin/standalone.sh"
+          ] ++ cfg.extraFlags
+        );
+      };
+    };
+  };
+}
