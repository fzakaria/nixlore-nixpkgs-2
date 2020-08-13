From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/switcheroo-control: added nixos option
Date: Thu, 13 Aug 2020 13:53:17 +0000
Message-ID: <95337.patch.f5f9a069d9d9@nixpkgs.nixlore.dev>
In-Reply-To: <95337@nixpkgs.nixlore.dev>
References: <95337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95337/commits/f5f9a069d9d95e7f1b2f5f2aea84a1d9b9411e52
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node/switcheroo-control: better formatting
---
 .../hardware/video/switcheroo-control.nix      | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 nixos/modules/hardware/video/switcheroo-control.nix

diff --git a/nixos/modules/hardware/video/switcheroo-control.nix b/nixos/modules/hardware/video/switcheroo-control.nix
new file mode 100644
index 000000000000..199adb2ad8f5
--- /dev/null
+++ b/nixos/modules/hardware/video/switcheroo-control.nix
@@ -0,0 +1,18 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+let
+  pkg = [ pkgs.switcheroo-control ];
+  cfg = config.services.switcherooControl;
+in {
+  options.services.switcherooControl = {
+    enable = mkEnableOption "switcheroo-control, a D-Bus service to check the availability of dual-GPU";
+  };
+
+  config = mkIf cfg.enable {
+    services.dbus.packages = pkg;
+    environment.systemPackages = pkg;
+    systemd.packages = pkg;
+    systemd.targets.multi-user.wants = [ "switcheroo-control.service" ];
+  };
+}
