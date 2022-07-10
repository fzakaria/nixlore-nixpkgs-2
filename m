From: "Erin Shepherd" <erin.shepherd@e43.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-userdbd: add option to enable
Date: Sun, 10 Jul 2022 09:30:45 +0000
Message-ID: <180952.patch.9c2614f21fc3@nixpkgs.nixlore.dev>
In-Reply-To: <180952@nixpkgs.nixlore.dev>
References: <180952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180952/commits/9c2614f21fc3cdab9d8a834a15cf4f1d86db4e96
X-GitHub-Login: erincandescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This service is shipped as a part of upstream systemd but not currently
incldued in NixOS. This change adds a configuration option which may
be used to enable it
---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/system/boot/systemd/userdbd.nix | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 nixos/modules/system/boot/systemd/userdbd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d04a4f93555f..01cc0655bcfe 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1215,6 +1215,7 @@
   ./system/boot/systemd/shutdown.nix
   ./system/boot/systemd/tmpfiles.nix
   ./system/boot/systemd/user.nix
+  ./system/boot/systemd/userdbd.nix
   ./system/boot/timesyncd.nix
   ./system/boot/tmp.nix
   ./system/etc/etc-activation.nix
diff --git a/nixos/modules/system/boot/systemd/userdbd.nix b/nixos/modules/system/boot/systemd/userdbd.nix
new file mode 100644
index 000000000000..7a24a15a72a0
--- /dev/null
+++ b/nixos/modules/system/boot/systemd/userdbd.nix
@@ -0,0 +1,26 @@
+{ config, lib, pkgs, utils, ... }:
+with lib;
+let
+  cfg = config.systemd.userdbd;
+  systemd = config.systemd.package;
+in
+{
+  options = {
+    systemd.userdbd.enable = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Whether to enable the systemd-userdbd user/group DB lookup service
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.additionalUpstreamSystemUnits = [
+      "systemd-userdbd.socket"
+      "systemd-userdbd.service"
+    ];
+
+    systemd.sockets.systemd-userdbd.wantedBy =  [ "sockets.target" ];
+  };
+}
