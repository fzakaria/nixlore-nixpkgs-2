From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: init MVP for module
Date: Wed, 04 Oct 2023 08:08:01 +0000
Message-ID: <258957.patch.a794e98bf64c@nixpkgs.nixlore.dev>
In-Reply-To: <258957@nixpkgs.nixlore.dev>
References: <258957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258957/commits/a794e98bf64ce3936bccc5be1b5d8ae42141b753
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/nushell.nix | 46 ++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 nixos/modules/programs/nushell.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4e2275cc661d..6eb84e3180ad 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -226,6 +226,7 @@
   ./programs/noisetorch.nix
   ./programs/npm.nix
   ./programs/ns-usbloader.nix
+  ./programs/nushell.nix
   ./programs/oblogout.nix
   ./programs/oddjobd.nix
   ./programs/openvpn3.nix
diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
new file mode 100644
index 000000000000..81892425a8c5
--- /dev/null
+++ b/nixos/modules/programs/nushell.nix
@@ -0,0 +1,46 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfge = config.environment;
+
+  cfg = config.programs.nushell;
+
+in
+
+{
+
+  options = {
+
+    programs.nushell = {
+
+      enable = mkOption {
+        default = false;
+        description = lib.mdDoc ''
+          Whether to configure nushell as an interactive shell.
+        '';
+        type = types.bool;
+      };
+
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    environment = mkMerge [
+      { systemPackages = [ pkgs.nushell ]; }
+
+      {
+        shells = [
+          "/run/current-system/sw/bin/nu"
+          "${pkgs.nushell}${pkgs.nushell.passthru.shellPath}"
+        ];
+      }
+    ];
+
+  };
+
+}
