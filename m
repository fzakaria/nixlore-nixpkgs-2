From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openrgb: init
Date: Wed, 02 Jun 2021 19:11:38 +0000
Message-ID: <125413.patch.db9417554555@nixpkgs.nixlore.dev>
In-Reply-To: <125413@nixpkgs.nixlore.dev>
References: <125413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125413/commits/db9417554555be9b774efaa238412e0fb64ce7d9
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/openrgb.nix | 59 ++++++++++++++++++++++++++++++
 nixos/modules/module-list.nix      |  1 +
 2 files changed, 60 insertions(+)
 create mode 100644 nixos/modules/hardware/openrgb.nix

diff --git a/nixos/modules/hardware/openrgb.nix b/nixos/modules/hardware/openrgb.nix
new file mode 100644
index 000000000000..796e6e54a321
--- /dev/null
+++ b/nixos/modules/hardware/openrgb.nix
@@ -0,0 +1,59 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.openrgb;
+in
+
+{
+  options.programs.openrgb = {
+    enable = mkEnableOption ''
+      OpenRGB support. Will install udev rules to allow for more devices
+      to be shown, and optionally run OpenRGB as a server
+    '';
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.openrgb;
+      description = "OpenRGB package to use for both client and potentially server.";
+    };
+
+    server.enable = mkEnableOption ''
+      OpenRGB server. OpenRGB will start as a system process, and launching
+      the OpenRGB client will attempt to connect to this server. This is
+      advantageous as users do not need to run OpenRGB with superuser
+      privileges to edit RGB settings in this case
+    '';
+
+    server.port = mkOption {
+      type = types.port;
+      default = 6742;
+      example = 7575;
+      description = "The port the OpenRGB server will listen.";
+    };
+  };
+
+  config = mkIf (cfg.enable || cfg.server.enable) {
+
+    # enable more RGB devices to be found
+    services.udev.packages = [ cfg.package ];
+
+    environment.systemPackages = [ cfg.package ];
+
+  } // (mkIf cfg.server.enable) {
+    # should be ran as root, to have write access to hardware
+    systemd.services.openrgb = {
+      description = "OpenRGB server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/openrgb --server --server-port ${toString cfg.server.port}";
+        Restart = "always";
+      };
+    };
+  };
+
+  meta.maintainers = [ maintainers.jonringer ];
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ebafb5ef5aab..ced7878b1537 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -61,6 +61,7 @@
   ./hardware/nitrokey.nix
   ./hardware/opengl.nix
   ./hardware/openrazer.nix
+  ./hardware/openrgb.nix
   ./hardware/pcmcia.nix
   ./hardware/printers.nix
   ./hardware/raid/hpsa.nix
