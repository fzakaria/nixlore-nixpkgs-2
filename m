From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/g810-led: init
Date: Fri, 03 Jul 2020 02:44:28 +0000
Message-ID: <92124.patch.992b26bf5774@nixpkgs.nixlore.dev>
In-Reply-To: <92124@nixpkgs.nixlore.dev>
References: <92124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92124/commits/992b26bf5774c74cfba5b4611116328292c51236
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/g810-led.nix | 59 +++++++++++++++++++++++++++++
 nixos/modules/module-list.nix       |  1 +
 2 files changed, 60 insertions(+)
 create mode 100644 nixos/modules/hardware/g810-led.nix

diff --git a/nixos/modules/hardware/g810-led.nix b/nixos/modules/hardware/g810-led.nix
new file mode 100644
index 000000000000..5c65594d40a9
--- /dev/null
+++ b/nixos/modules/hardware/g810-led.nix
@@ -0,0 +1,59 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.g810-led;
+in
+{
+  options.hardware.g810-led = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to apply a g810-led profile when a compatible keyboard
+        is connected.
+      '';
+    };
+
+    profile = mkOption {
+      type = types.path;
+      description = ''
+        The profile file to be applied, samples can be found at:
+        https://github.com/MatMoul/g810-led/tree/master/sample_profiles
+      '';
+    };
+
+    enableFlashingWorkaround = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to turn off all LEDs on shutdown and reboot.
+        Enable this if your keyboard flashes 3 times on boot.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    services.udev.packages = [
+      (pkgs.g810-led.override { profile = cfg.profile; })
+    ];
+
+    # Workaround mentioned here:
+    # https://github.com/MatMoul/g810-led/blob/14e331ad2ab7c5ffb546e0c14dd6164b517ff9ca/PROFILES.md
+    systemd.services.g810-led-workaround = mkIf cfg.enableFlashingWorkaround {
+      description = "Turn off all g810-led keys";
+      script = "${pkgs.g810-led}/bin/g810-led -a 000000";
+
+      serviceConfig.Type = "oneshot";
+      unitConfig.DefaultDependencies = false;
+
+      wantedBy = [ "shutdown.target" ];
+      before = [ "shutdown.target" "reboot.target" "halt.target" ];
+    };
+  };
+
+  meta.maintainers = [ maintainers.samuelgrf ];
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cf25ae3157e6..107270b69551 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -47,6 +47,7 @@
   ./hardware/cpu/intel-microcode.nix
   ./hardware/digitalbitbox.nix
   ./hardware/device-tree.nix
+  ./hardware/g810-led.nix
   ./hardware/sensor/iio.nix
   ./hardware/ksm.nix
   ./hardware/ledger.nix
