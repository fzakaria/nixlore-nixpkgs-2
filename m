From: "sauricat" <linshu1729@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/asusd: init
Date: Thu, 16 Jun 2022 22:13:37 +0000
Message-ID: <177940.patch.cb56884ff2e0@nixpkgs.nixlore.dev>
In-Reply-To: <177940@nixpkgs.nixlore.dev>
References: <177940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177940/commits/cb56884ff2e0cbcc3d0bfe57b1497746445befa3
X-GitHub-Login: sauricat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/hardware/asusd.nix | 52 +++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 nixos/modules/services/hardware/asusd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2062b8335476..0c97a992347e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -431,6 +431,7 @@
   ./services/games/terraria.nix
   ./services/hardware/acpid.nix
   ./services/hardware/actkbd.nix
+  ./services/hardware/asusd.nix
   ./services/hardware/auto-cpufreq.nix
   ./services/hardware/bluetooth.nix
   ./services/hardware/bolt.nix
diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
new file mode 100644
index 000000000000..a8aaa4d897f6
--- /dev/null
+++ b/nixos/modules/services/hardware/asusd.nix
@@ -0,0 +1,52 @@
+# asusd daemon.
+
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.asusd;
+in
+{
+  options = {
+    services.asusd = {
+      enable = lib.mkEnableOption "ASUS Notebook Control";
+      ledmodesFile = lib.mkOption {
+        type = lib.types.str;
+        default = "${pkgs.asusctl}/etc/asusd/asusd-ledmodes.toml";
+        defaultText = "\${pkgs.asusctl}/etc/asusd/asusd-ledmodes.toml";
+        description = "The ledmodes settings to be used by asusd";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.asusd = {
+      description = "ASUS Notebook Control";
+      before = [ "multi-user.target" ];
+      startLimitIntervalSec = 200;
+      startLimitBurst = 2;
+      environment."IS_SERVICE" = "1";
+      serviceConfig = {
+        ExecStart = "${pkgs.asusctl}/bin/asusd";
+        Restart = "on-failure";
+        RestartSec = 1;
+        Type = "dbus";
+        BusName = "org.asuslinux.Daemon";
+        SELinuxContext = "system_u:system_r:unconfined_t:s0";
+      };
+    };
+    systemd.user.services.asus-notify = {
+      description = "ASUS Notifications";
+      wantedBy = [ "default.target" ];
+      startLimitIntervalSec = 200;
+      startLimitBurst = 2;
+      serviceConfig = {
+        ExecStart = "${pkgs.asusctl}/bin/asus-notify";
+        Restart = "always";
+        RestartSec = 1;
+      };
+    };
+    services.dbus.packages = [ pkgs.asusctl ];
+    environment.etc."asusd/asusd-ledmodes.toml".source = cfg.ledmodesFile;
+  };
+
+  meta.maintainers = with lib.maintainers; [ sauricat ];
+}
