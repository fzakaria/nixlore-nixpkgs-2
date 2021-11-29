From: "Rasmus Thomsen" <oss@cogitri.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/supergfxd: init
Date: Mon, 29 Nov 2021 00:26:52 +0000
Message-ID: <147786.patch.e18e06c8677c@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786/commits/e18e06c8677c605b7f0421602409cfcce0299a05
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/misc/supergfxd.nix | 55 +++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 nixos/modules/services/misc/supergfxd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 759c31ef28b0..3b54c4c9eb53 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -637,6 +637,7 @@
   ./services/misc/sssd.nix
   ./services/misc/subsonic.nix
   ./services/misc/sundtek.nix
+  ./services/misc/supergfxd.nix
   ./services/misc/svnserve.nix
   ./services/misc/synergy.nix
   ./services/misc/sysprof.nix
diff --git a/nixos/modules/services/misc/supergfxd.nix b/nixos/modules/services/misc/supergfxd.nix
new file mode 100644
index 000000000000..bb8d0fdf8ab4
--- /dev/null
+++ b/nixos/modules/services/misc/supergfxd.nix
@@ -0,0 +1,55 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.supergfxd;
+  configFile = pkgs.writeText "supergfxd.conf" (builtins.toJSON ({
+    gfx_mode = cfg.gfx-mode;
+    gfx_managed = cfg.gfx-managed;
+    gfx_vfio_enable = cfg.gfx-vfio-enable;
+  }));
+in
+{
+  ###### interface
+
+  options = {
+    services.supergfxd = {
+      enable = mkOption {
+        description = ''
+          Enable this option to enable control of GPU modes with supergfxd.
+
+          This permits you to switch between integrated, hybrid and dedicated
+          graphics modes on supported laptops.
+        '';
+        type = types.bool;
+        default = false;
+      };
+      gfx-mode = mkOption {
+        description = "Sets the default GPU mode that is applied on boot.";
+        type = types.enum [ "Nvidia" "Integrated" "Compute" "Vfio" "Egpu" "Hybrid" ];
+        default = "Hybrid";
+      };
+      gfx-managed = mkOption {
+        description = "Sets if the graphics management is enabled";
+        type = types.bool;
+        default = true;
+      };
+      gfx-vfio-enable = mkOption {
+        description = "Sets if VFIO-Passthrough of the dedicated GPU is enabled.";
+        type = types.bool;
+        default = false;
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf config.services.supergfxd.enable {
+    environment.systemPackages = with pkgs; [ supergfxctl ];
+    services.dbus.packages = with pkgs; [ supergfxctl ];
+    services.udev.packages = with pkgs; [ supergfxctl ];
+    systemd.packages = with pkgs; [ supergfxctl ];
+    environment.etc."supergfxd.conf".source = configFile;
+  };
+}
