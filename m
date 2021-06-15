From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] Moved service and added to module-list
Date: Tue, 15 Jun 2021 20:03:25 +0000
Message-ID: <126987.patch.372b5791e773@nixpkgs.nixlore.dev>
In-Reply-To: <126987@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987/commits/372b5791e773de75adcd896b9b82bdb5939b32d5
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/system/check-updates.nix | 106 ++++++++++++++++++
 nixos/modules/tasks/notify-updates.nix        | 106 ------------------
 3 files changed, 107 insertions(+), 106 deletions(-)
 create mode 100644 nixos/modules/services/system/check-updates.nix
 delete mode 100644 nixos/modules/tasks/notify-updates.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2938f79fb16a..048ee791a11e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -896,6 +896,7 @@
   ./services/security/usbguard.nix
   ./services/security/vault.nix
   ./services/security/yubikey-agent.nix
+  ./services/system/check-updates.nix
   ./services/system/cloud-init.nix
   ./services/system/dbus.nix
   ./services/system/earlyoom.nix
diff --git a/nixos/modules/services/system/check-updates.nix b/nixos/modules/services/system/check-updates.nix
new file mode 100644
index 000000000000..819d436a9c2c
--- /dev/null
+++ b/nixos/modules/services/system/check-updates.nix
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
+          Whether to notify the user when there are NixOS updates available
+        '';
+      };
+
+      channel = mkOption {
+        type = types.str;
+        example = "https://nixos.org/channels/nixos-unstable";
+        description = ''
+          The URI of the NixOS channel to use for checking updates.
+          By default, this is the channel set using
+          <command>nix-channel</command> (run <literal>nix-channel
+          --list</literal> to see the current value).
+        '';
+      };
+
+      update-available-script = mkOption {
+        type = types.nullOr types.str;
+        default = ''
+          ${pkgs.libnotify}/bin/notify-send "Update Available" "Incoming git revision: $incoming\nCurrent git revision: $current"
+        '';
+        description = ''
+          Shell script to execute if an update is detected. Git revisions
+          for the current and incoming systems are stored in the environment
+          variables $current and $incoming (respectfully).
+        '';
+      };
+
+      up-to-date-script = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = ''
+          ${pks.libnotify}/bin/notify-send "System up to date"
+        '';
+        description = ''
+          Shell script to execute if no update is detected. The git revision
+          for the current system is stored in environment variable $current.
+        '';
+      };
+
+      error-script = mkOption {
+        type = types.nullOr types.str;
+        default = ''
+          ${pkgs.libnotify}/bin/notify-send "Error occured while checking for updates." "$error"
+        '';
+        description = ''
+          Shell script to execute if an error occurs while attempting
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
+      description = "Notify available NixOS Updates";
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
+        current=$(cat /nix/var/nix/profiles/system/nixos-version | sed 's/.*\.\([0-9a-f]*\)$/\1/')
+        length=$(echo -n $current | wc -c)
+
+        incoming=$(curl -N -L ${cfg.channel}/git-revision | cut -c 1-$length 2>&1)
+        unset length
+
+        if [ $? -eq 0 ]; then
+          if ! [ $incoming = $current ]; then
+            ${cfg.update-available-script}
+          else
+            unset incoming
+            ${cfg.up-to-date-script}
+          fi
+        else
+          error=$incoming
+          unset current
+          unset incoming
+          ${cfg.error-script}
+        fi
+      '';
+    };
+  };
+}
diff --git a/nixos/modules/tasks/notify-updates.nix b/nixos/modules/tasks/notify-updates.nix
deleted file mode 100644
index 819d436a9c2c..000000000000
--- a/nixos/modules/tasks/notify-updates.nix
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
-          Whether to notify the user when there are NixOS updates available
-        '';
-      };
-
-      channel = mkOption {
-        type = types.str;
-        example = "https://nixos.org/channels/nixos-unstable";
-        description = ''
-          The URI of the NixOS channel to use for checking updates.
-          By default, this is the channel set using
-          <command>nix-channel</command> (run <literal>nix-channel
-          --list</literal> to see the current value).
-        '';
-      };
-
-      update-available-script = mkOption {
-        type = types.nullOr types.str;
-        default = ''
-          ${pkgs.libnotify}/bin/notify-send "Update Available" "Incoming git revision: $incoming\nCurrent git revision: $current"
-        '';
-        description = ''
-          Shell script to execute if an update is detected. Git revisions
-          for the current and incoming systems are stored in the environment
-          variables $current and $incoming (respectfully).
-        '';
-      };
-
-      up-to-date-script = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = ''
-          ${pks.libnotify}/bin/notify-send "System up to date"
-        '';
-        description = ''
-          Shell script to execute if no update is detected. The git revision
-          for the current system is stored in environment variable $current.
-        '';
-      };
-
-      error-script = mkOption {
-        type = types.nullOr types.str;
-        default = ''
-          ${pkgs.libnotify}/bin/notify-send "Error occured while checking for updates." "$error"
-        '';
-        description = ''
-          Shell script to execute if an error occurs while attempting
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
-      description = "Notify available NixOS Updates";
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
-        current=$(cat /nix/var/nix/profiles/system/nixos-version | sed 's/.*\.\([0-9a-f]*\)$/\1/')
-        length=$(echo -n $current | wc -c)
-
-        incoming=$(curl -N -L ${cfg.channel}/git-revision | cut -c 1-$length 2>&1)
-        unset length
-
-        if [ $? -eq 0 ]; then
-          if ! [ $incoming = $current ]; then
-            ${cfg.update-available-script}
-          else
-            unset incoming
-            ${cfg.up-to-date-script}
-          fi
-        else
-          error=$incoming
-          unset current
-          unset incoming
-          ${cfg.error-script}
-        fi
-      '';
-    };
-  };
-}
