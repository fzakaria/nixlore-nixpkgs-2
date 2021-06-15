From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] check-updates.nix -> notify-updates.nix
Date: Tue, 15 Jun 2021 20:03:34 +0000
Message-ID: <126987.patch.dcbaa2087017@nixpkgs.nixlore.dev>
In-Reply-To: <126987@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987/commits/dcbaa2087017ce6640ff4eba70993c22e9122495
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   2 +-
 .../modules/services/system/check-updates.nix | 106 ------------------
 .../services/system/notify-updates.nix        | 106 ++++++++++++++++++
 3 files changed, 107 insertions(+), 107 deletions(-)
 delete mode 100644 nixos/modules/services/system/check-updates.nix
 create mode 100644 nixos/modules/services/system/notify-updates.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 048ee791a11e..6b618593db21 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -896,7 +896,6 @@
   ./services/security/usbguard.nix
   ./services/security/vault.nix
   ./services/security/yubikey-agent.nix
-  ./services/system/check-updates.nix
   ./services/system/cloud-init.nix
   ./services/system/dbus.nix
   ./services/system/earlyoom.nix
@@ -909,6 +908,7 @@
   ./services/torrent/deluge.nix
   ./services/torrent/flexget.nix
   ./services/torrent/magnetico.nix
+  ./services/system/notify-updates.nix
   ./services/torrent/opentracker.nix
   ./services/torrent/peerflix.nix
   ./services/torrent/rtorrent.nix
diff --git a/nixos/modules/services/system/check-updates.nix b/nixos/modules/services/system/check-updates.nix
deleted file mode 100644
index 399b78c980fc..000000000000
--- a/nixos/modules/services/system/check-updates.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let cfg = config.system.notifyUpdates;
-
-in {
-  options = {
-    system.notifyUpdates = {
-
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to notify the user when there are NixOS updates available.
-          If enabled, the user service is made available and can be manually
-          enabled to activated with a user timer.
-        '';
-      };
-
-      channel = mkOption {
-        type = types.str;
-        example = "https://nixos.org/channels/nixos-unstable";
-        description = ''
-          The URI of the NixOS channel to use for checking updates.
-        '';
-      };
-
-      update-available-script = mkOption {
-        type = types.nullOr types.str;
-        default = ''
-          ${pkgs.libnotify}/bin/notify-send -a "Update Notifier" \
-              "Update Available" \
-              "Incoming git revision: $incoming\nCurrent git revision: $current"
-        '';
-        description = ''
-          Bash script to execute if an update is detected. Git revisions
-          for the current and incoming systems are stored in the environment
-          variables $current and $incoming (respectfully).
-        '';
-      };
-
-      up-to-date-script = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = ''
-          ${pkgs.libnotify}/bin/notify-send -a "Update Notifier" "System up is to date"
-        '';
-        description = ''
-          Bash script to execute if no update is detected. The git revision
-          for the current system is stored in environment variable $current.
-        '';
-      };
-
-      error-script = mkOption {
-        type = types.nullOr types.str;
-        default = ''
-          ${pkgs.libnotify}/bin/notify-send -a "Update Notifier" "Error occured while checking for updates." "$error"
-        '';
-        description = ''
-          Bash script to execute if an error occurs while attempting
-          to retrieve updated value. The environment variable $error
-          contains the error produced.
-        '';
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    systemd.user.services.nixos-notify-updates = {
-      description = "Notify user that there are available NixOS updates";
-
-      restartIfChanged = true;
-
-      serviceConfig.Type = "oneshot";
-
-      environment = config.nix.envVars // {
-        inherit (config.environment.sessionVariables) NIX_PATH;
-      };
-
-      path = with pkgs; [ coreutils curl gnused ];
-
-      script = ''
-        if incoming=$(curl -sSNL ${cfg.channel}/git-revision 2>&1) ; then
-          current=$(cat /nix/var/nix/profiles/system/nixos-version | sed 's/.*\.\([0-9a-f]*\)$/\1/')
-          length=$(echo -n $current | wc -c)
-
-          incoming=$(echo -n $incoming | cut -c 1-$length)
-          unset length
-
-          if [ $incoming = $current ]; then
-            unset incoming
-            ${builtins.toString cfg.up-to-date-script}
-          else
-            ${builtins.toString cfg.update-available-script}
-          fi
-        else
-          error=$incoming
-          unset incoming
-          ${builtins.toString cfg.error-script}
-        fi
-      '';
-    };
-  };
-}
diff --git a/nixos/modules/services/system/notify-updates.nix b/nixos/modules/services/system/notify-updates.nix
new file mode 100644
index 000000000000..399b78c980fc
--- /dev/null
+++ b/nixos/modules/services/system/notify-updates.nix
@@ -0,0 +1,106 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.system.notifyUpdates;
+
+in {
+  options = {
+    system.notifyUpdates = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to notify the user when there are NixOS updates available.
+          If enabled, the user service is made available and can be manually
+          enabled to activated with a user timer.
+        '';
+      };
+
+      channel = mkOption {
+        type = types.str;
+        example = "https://nixos.org/channels/nixos-unstable";
+        description = ''
+          The URI of the NixOS channel to use for checking updates.
+        '';
+      };
+
+      update-available-script = mkOption {
+        type = types.nullOr types.str;
+        default = ''
+          ${pkgs.libnotify}/bin/notify-send -a "Update Notifier" \
+              "Update Available" \
+              "Incoming git revision: $incoming\nCurrent git revision: $current"
+        '';
+        description = ''
+          Bash script to execute if an update is detected. Git revisions
+          for the current and incoming systems are stored in the environment
+          variables $current and $incoming (respectfully).
+        '';
+      };
+
+      up-to-date-script = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = ''
+          ${pkgs.libnotify}/bin/notify-send -a "Update Notifier" "System up is to date"
+        '';
+        description = ''
+          Bash script to execute if no update is detected. The git revision
+          for the current system is stored in environment variable $current.
+        '';
+      };
+
+      error-script = mkOption {
+        type = types.nullOr types.str;
+        default = ''
+          ${pkgs.libnotify}/bin/notify-send -a "Update Notifier" "Error occured while checking for updates." "$error"
+        '';
+        description = ''
+          Bash script to execute if an error occurs while attempting
+          to retrieve updated value. The environment variable $error
+          contains the error produced.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    systemd.user.services.nixos-notify-updates = {
+      description = "Notify user that there are available NixOS updates";
+
+      restartIfChanged = true;
+
+      serviceConfig.Type = "oneshot";
+
+      environment = config.nix.envVars // {
+        inherit (config.environment.sessionVariables) NIX_PATH;
+      };
+
+      path = with pkgs; [ coreutils curl gnused ];
+
+      script = ''
+        if incoming=$(curl -sSNL ${cfg.channel}/git-revision 2>&1) ; then
+          current=$(cat /nix/var/nix/profiles/system/nixos-version | sed 's/.*\.\([0-9a-f]*\)$/\1/')
+          length=$(echo -n $current | wc -c)
+
+          incoming=$(echo -n $incoming | cut -c 1-$length)
+          unset length
+
+          if [ $incoming = $current ]; then
+            unset incoming
+            ${builtins.toString cfg.up-to-date-script}
+          else
+            ${builtins.toString cfg.update-available-script}
+          fi
+        else
+          error=$incoming
+          unset incoming
+          ${builtins.toString cfg.error-script}
+        fi
+      '';
+    };
+  };
+}
