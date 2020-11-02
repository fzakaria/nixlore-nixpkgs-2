From: "hexchen" <hexchen@lilwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/decklink: init
Date: Mon, 02 Nov 2020 18:34:54 +0000
Message-ID: <102512.patch.96b1cabc810e@nixpkgs.nixlore.dev>
In-Reply-To: <102512@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512/commits/96b1cabc810ef841c35a738193615da48f906017
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/decklink.nix | 17 +++++++++++++++++
 nixos/modules/module-list.nix       |  1 +
 2 files changed, 18 insertions(+)
 create mode 100644 nixos/modules/hardware/decklink.nix

diff --git a/nixos/modules/hardware/decklink.nix b/nixos/modules/hardware/decklink.nix
new file mode 100644
index 000000000000..f0562d4f19e6
--- /dev/null
+++ b/nixos/modules/hardware/decklink.nix
@@ -0,0 +1,17 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.decklink;
+  kernelPackages = config.boot.kernelPackages;
+in
+{
+  options.hardware.decklink.enable = mkEnableOption "hardware support for the Blackmagic Design Decklink audio/video interfaces";
+
+  config = mkIf cfg.enable {
+    boot.kernelModules = [ "blackmagic" "blackmagic-io" "snd_blackmagic-io" ];
+    boot.extraModulePackages = [ kernelPackages.decklink ];
+    systemd.packages = [ pkgs.blackmagicDesktopVideo ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9eca0b8d65f2..7298569f135a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -47,6 +47,7 @@
   ./hardware/cpu/intel-microcode.nix
   ./hardware/corectrl.nix
   ./hardware/digitalbitbox.nix
+  ./hardware/decklink.nix
   ./hardware/device-tree.nix
   ./hardware/gkraken.nix
   ./hardware/flirc.nix
