From: "Solene Rapenne" <solene.rapenne@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems: add automatic nilfs2 detection
Date: Fri, 30 Sep 2022 21:49:06 +0000
Message-ID: <193773.patch.23d5c9038e6c@nixpkgs.nixlore.dev>
In-Reply-To: <193773@nixpkgs.nixlore.dev>
References: <193773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193773/commits/23d5c9038e6c1925e4a78f33d36eb0f8cc3d980b
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/tasks/filesystems/nilfs2.nix | 63 ++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 nixos/modules/tasks/filesystems/nilfs2.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5568577909b9..06a0bdcc47ba 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1256,6 +1256,7 @@
   ./tasks/filesystems/f2fs.nix
   ./tasks/filesystems/jfs.nix
   ./tasks/filesystems/nfs.nix
+  ./tasks/filesystems/nilfs2.nix
   ./tasks/filesystems/ntfs.nix
   ./tasks/filesystems/reiserfs.nix
   ./tasks/filesystems/unionfs-fuse.nix
diff --git a/nixos/modules/tasks/filesystems/nilfs2.nix b/nixos/modules/tasks/filesystems/nilfs2.nix
new file mode 100644
index 000000000000..72d36968f6a1
--- /dev/null
+++ b/nixos/modules/tasks/filesystems/nilfs2.nix
@@ -0,0 +1,63 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  inInitrd = any (fs: fs == "nilfs2") config.boot.initrd.supportedFilesystems;
+
+  # this file is mandatory for nilfs_cleanerd - can be empty
+  cleaner_conf = pkgs.writeText "nilfs_cleanerd.conf" ''
+    ${concatStringsSep "\n" (attrValues (flip mapAttrs config.boot.nilfs2.cleanerd_conf (name: def:
+      optionalString (def != "")
+        ''
+          ${name} = ${def}
+        '')))}
+  '';
+
+in
+
+{
+  config = mkIf (any (fs: fs == "nilfs2") config.boot.supportedFilesystems) {
+
+    system.fsPackages = [ pkgs.nilfs-utils ];
+
+    boot.initrd.availableKernelModules = mkIf inInitrd [ "nilfs2" ];
+
+    boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable)
+      ''
+        copy_bin_and_libs ${pkgs.nilfs-utils}/bin/chcp
+        copy_bin_and_libs ${pkgs.nilfs-utils}/bin/lscp
+        copy_bin_and_libs ${pkgs.nilfs-utils}/bin/mkcp
+        copy_bin_and_libs ${pkgs.nilfs-utils}/bin/mount.nilfs2
+        copy_bin_and_libs ${pkgs.nilfs-utils}/bin/nilfs-clean
+        copy_bin_and_libs ${pkgs.nilfs-utils}/bin/nilfs-resize
+        copy_bin_and_libs ${pkgs.nilfs-utils}/bin/rmcp
+      '';
+
+    environment.etc = {
+      "nilfs_cleanerd.conf".source = cleaner_conf;
+    };
+
+  };
+
+  options = {
+    boot.nilfs2 = {
+      cleanerd_conf = mkOption {
+        type = types.attrsOf types.lines;
+        default = {};
+        example = ''
+        {
+          protection_period = "3600";
+          cleaning_interval = "120";
+        }
+        '';
+        description = lib.mdDoc ''
+          Content of nilfs_cleanerd.conf used to manage garbage collector behavior.
+
+          More information in nilfs_cleanerd.conf man page.
+        '';
+      };
+    };
+  };
+}
