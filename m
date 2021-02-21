From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/uresourced: init
Date: Sun, 21 Feb 2021 15:01:39 +0000
Message-ID: <113913.patch.a9a58f1059a1@nixpkgs.nixlore.dev>
In-Reply-To: <113913@nixpkgs.nixlore.dev>
References: <113913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113913/commits/a9a58f1059a100c8be40e881941066ba4e5f9168
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a service that is designed as a temporary
solution to https://github.com/systemd/systemd/issues/15028
---
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/services/system/uresourced.nix | 37 ++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 nixos/modules/services/system/uresourced.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3055459e7818..39fc1e5bd520 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -859,6 +859,7 @@
   ./services/system/nscd.nix
   ./services/system/saslauthd.nix
   ./services/system/uptimed.nix
+  ./services/system/uresourced.nix
   ./services/torrent/deluge.nix
   ./services/torrent/flexget.nix
   ./services/torrent/magnetico.nix
diff --git a/nixos/modules/services/system/uresourced.nix b/nixos/modules/services/system/uresourced.nix
new file mode 100644
index 000000000000..ff140371b0f5
--- /dev/null
+++ b/nixos/modules/services/system/uresourced.nix
@@ -0,0 +1,37 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.uresourced;
+
+in
+
+{
+  options = {
+    services.uresourced = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Uresourced, a daemon that dynamically assigns a resource allocation to the active graphical user.
+          If the user has an active graphical session managed using systemd (e.g. GNOME), then the memory
+          allocation will be used to protect the sessions core processes (session.slice)";
+      '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.packages = [
+      pkgs.uresourced
+    ];
+
+    services.dbus.packages = [
+      pkgs.uresourced
+    ];
+
+    environment.etc."uresourced.conf".source = "${pkgs.uresourced}/etc/uresourced.conf";
+  };
+}
