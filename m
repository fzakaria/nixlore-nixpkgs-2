From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hip: add module to easily fix software with hardcoded hip path
Date: Thu, 10 Nov 2022 14:04:58 +0000
Message-ID: <200537.patch.8c39640ca7ca@nixpkgs.nixlore.dev>
In-Reply-To: <200537@nixpkgs.nixlore.dev>
References: <200537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200537/commits/8c39640ca7caf83171ff3df6e959c529613cddde
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/modules/hardware/hip.nix | 21 +++++++++++++++++++++
 nixos/modules/module-list.nix  |  1 +
 2 files changed, 22 insertions(+)
 create mode 100644 nixos/modules/hardware/hip.nix

diff --git a/nixos/modules/hardware/hip.nix b/nixos/modules/hardware/hip.nix
new file mode 100644
index 000000000000..5b16e5b9c5b6
--- /dev/null
+++ b/nixos/modules/hardware/hip.nix
@@ -0,0 +1,21 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.hardware.hip;
+
+in
+
+{
+  options.hardware.hip = {
+    enable = lib.mkEnableOption (lib.mdDoc "Heterogeneous-Compute Interface for Portability (HIP)");
+  };
+
+  config = mkIf cfg.enable {
+    systemd.tmpfiles.rules = [
+      "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.hip}"
+    ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 53439accd659..c84747f2c858 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -52,6 +52,7 @@
   ./hardware/digitalbitbox.nix
   ./hardware/device-tree.nix
   ./hardware/gkraken.nix
+  ./hardware/hip.nix
   ./hardware/flirc.nix
   ./hardware/gpgsmartcards.nix
   ./hardware/i2c.nix
