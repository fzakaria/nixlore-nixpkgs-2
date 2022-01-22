From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/swaync: init module
Date: Sat, 22 Jan 2022 10:24:04 +0000
Message-ID: <156153.patch.d059e2d807df@nixpkgs.nixlore.dev>
In-Reply-To: <156153@nixpkgs.nixlore.dev>
References: <156153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156153/commits/d059e2d807df5cd43b0b0c8b1ad177a5d91a76ad
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix     |  1 +
 nixos/modules/programs/swaync.nix | 38 +++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 nixos/modules/programs/swaync.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b2cb803e20e..12a43411ad31 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -201,6 +201,7 @@
   ./programs/starship.nix
   ./programs/steam.nix
   ./programs/sway.nix
+  ./programs/swaync.nix
   ./programs/system-config-printer.nix
   ./programs/thefuck.nix
   ./programs/tilp2.nix
diff --git a/nixos/modules/programs/swaync.nix b/nixos/modules/programs/swaync.nix
new file mode 100644
index 000000000000..4315946d675b
--- /dev/null
+++ b/nixos/modules/programs/swaync.nix
@@ -0,0 +1,38 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let cfg = config.programs.swaync;
+
+in
+{
+
+  options = {
+
+    programs.swaync = {
+
+      enable = mkEnableOption "Sway Notification Center";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.swaync;
+        defaultText = literalExpression "pkgs.swaync";
+        description = "SwayNotificationCenter derivation to use.";
+      };
+
+    };
+
+  };
+
+
+  config = mkIf config.programs.evince.enable {
+
+    environment.systemPackages = [ cfg.package ];
+
+    services.dbus.packages = [ cfg.package ];
+
+    systemd.packages = [ cfg.package ];
+
+  };
+
+}
