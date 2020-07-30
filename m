From: "Kovacsics Robert" <rmk35@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/spacenavd: Add spacenavd service
Date: Thu, 30 Jul 2020 13:27:25 +0000
Message-ID: <94234.patch.dbb21f63215a@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234/commits/dbb21f63215a31f315c9332b1556d683c8892ea2
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This runs the driver for 3D mice such as Space Navigator, Space Pilot or
Space mouse.
---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/spacenavd.nix | 30 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/services/hardware/spacenavd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 585cef9b42ec..2a882aeb30af 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -359,6 +359,7 @@
   ./services/hardware/sane.nix
   ./services/hardware/sane_extra_backends/brscan4.nix
   ./services/hardware/sane_extra_backends/dsseries.nix
+  ./services/hardware/spacenavd.nix
   ./services/hardware/tcsd.nix
   ./services/hardware/tlp.nix
   ./services/hardware/thinkfan.nix
diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
new file mode 100644
index 000000000000..580b9ef085d0
--- /dev/null
+++ b/nixos/modules/services/hardware/spacenavd.nix
@@ -0,0 +1,30 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.spacenavd;
+in
+{
+  options.hardware.spacenavd = {
+    enable = mkOption {
+      default = false;
+      example = true;
+      description = ''
+        Whether to enable spacenavd, a daemon which interprets the input from
+        3D mice in supported applications (Blender and OpenSCAD).
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.spacenavd = {
+      description = "Space Navigator 3D mice driver";
+      wantedBy = [ "multi-user.target" ];
+      partOf = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.spacenavd}/bin/spacenavd -d";
+      };
+    };
+  };
+}
