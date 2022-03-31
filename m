From: "Tom Sydney Kerckhove" <syd@cs-syd.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] RFC: Disk quota module
Date: Thu, 31 Mar 2022 14:08:06 +0000
Message-ID: <166575.patch.61d6b238df95@nixpkgs.nixlore.dev>
In-Reply-To: <166575@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575/commits/61d6b238df9517dd550ca110e05a90f3030259c3
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/tasks/filesystems/quotas.nix | 115 +++++++++++++++++++++
 nixos/tests/quotas.nix                     |  58 +++++++++++
 3 files changed, 174 insertions(+)
 create mode 100644 nixos/modules/tasks/filesystems/quotas.nix
 create mode 100644 nixos/tests/quotas.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a9ed8f251283..97413b845045 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1199,6 +1199,7 @@
   ./tasks/filesystems/jfs.nix
   ./tasks/filesystems/nfs.nix
   ./tasks/filesystems/ntfs.nix
+  ./tasks/filesystems/quotas.nix
   ./tasks/filesystems/reiserfs.nix
   ./tasks/filesystems/unionfs-fuse.nix
   ./tasks/filesystems/vboxsf.nix
diff --git a/nixos/modules/tasks/filesystems/quotas.nix b/nixos/modules/tasks/filesystems/quotas.nix
new file mode 100644
index 000000000000..75dd5ffe9dfa
--- /dev/null
+++ b/nixos/modules/tasks/filesystems/quotas.nix
@@ -0,0 +1,115 @@
+{ pkgs
+, lib
+, config
+, ...
+}:
+with lib;
+let
+  cfg = config.quotas;
+
+  quotaType = types.submodule
+    {
+      options = {
+        enable = mkEnableOption "Disk quota";
+        block-softlimit = mkOption {
+          type = types.int;
+          description = "Soft limit on blocks (1 block is 1 kilobyte)";
+          default = 0;
+        };
+        block-hardlimit = mkOption {
+          type = types.int;
+          description = "Hard limit on blocks (1 block is 1 kilobyte)";
+          default = 0;
+        };
+        inode-softlimit = mkOption {
+          type = types.int;
+          description = "Soft limit on inodes";
+          default = 0;
+        };
+        inode-hardlimit = mkOption {
+          type = types.int;
+          description = "Hard limit on inodes";
+          default = 0;
+        };
+      };
+    };
+in
+{
+  options.quotas = {
+    enable = mkEnableOption "Disk Quotas";
+    fileSystems = mkOption {
+      type = types.attrsOf (types.submodule {
+        options = {
+          enable = mkEnableOption "Disk quota for this filesystem";
+          userquotas = mkOption {
+            type = types.attrsOf quotaType;
+            description = "Quotas per user";
+            default = { };
+          };
+          groupquotas = mkOption {
+            type = types.attrsOf quotaType;
+            description = "Quotas per group";
+            default = { };
+          };
+        };
+      });
+      default = { };
+      description = "Quotas settings";
+    };
+  };
+  config = mkIf (cfg.enable) {
+    environment.systemPackages = [ pkgs.quota ];
+    fileSystems = mapAttrs
+      (name: fs: {
+        options = [
+          "defaults"
+          "usrquota"
+          "grpquota"
+          "jqfmt=vfsv0"
+        ];
+      })
+      cfg.fileSystems;
+    systemd.services.set-disk-quotas =
+      let
+        setUserQuotaScript = fs: user: q: with q; optionalString enable ''
+          setquota -u ${user} \
+            ${builtins.toString block-softlimit} \
+            ${builtins.toString block-hardlimit} \
+            ${builtins.toString inode-softlimit} \
+            ${builtins.toString inode-hardlimit} \
+            ${fs}
+        '';
+        setUserQuotasScript = fsName: userquotas: concatStringsSep "\n" (mapAttrsToList (setUserQuotaScript fsName) userquotas);
+        setGroupQuotaScript = fs: group: q: with q; optionalString enable ''
+          setquota -g ${group} \
+            ${builtins.toString block-softlimit} \
+            ${builtins.toString block-hardlimit} \
+            ${builtins.toString inode-softlimit} \
+            ${builtins.toString inode-hardlimit} \
+            ${fs}
+        '';
+        setGroupQuotasScript = fsName: userquotas: concatStringsSep "\n" (mapAttrsToList (setGroupQuotaScript fsName) userquotas);
+        setFsQuotasScript = fsName: fs: ''
+          ${setUserQuotasScript fsName fs.userquotas}
+          ${setGroupQuotasScript fsName fs.groupquotas}
+        '';
+        setQuotaScripts = concatStringsSep "\n" (mapAttrsToList setFsQuotasScript cfg.fileSystems);
+      in
+      {
+        description = "Set quotas for all filesystems";
+        path = [ pkgs.quota ];
+        wantedBy = [ "local-fs.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          # First turn off the quotas to safely run `quotacheck`.
+          # See https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/6/html/storage_administration_guide/disk-quotas-keep-accurate
+          ExecStart = "${pkgs.writeShellScript "set-disk-quotas" ''
+            quotaoff --all --user --group --verbose
+            quotacheck --all --user --no-remount --verbose
+            quotaon --all --user --group --verbose
+            ${setQuotaScripts}
+          ''}";
+        };
+      };
+  };
+}
diff --git a/nixos/tests/quotas.nix b/nixos/tests/quotas.nix
new file mode 100644
index 000000000000..87e97c459df3
--- /dev/null
+++ b/nixos/tests/quotas.nix
@@ -0,0 +1,58 @@
+import ./make-test-python.nix ({pkgs, ... }:
+{ 
+  name = "quotas";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ zupo ];
+  };
+  nodes.machine = {
+    virtualisation = {
+      emptyDiskImages = [ 1 ];
+      fileSystems = {
+        "/mnt" = {
+          device = "/dev/vdb";
+          fsType = "ext4";
+          autoFormat = true;
+          options = [
+            "defaults"
+            # Not sure why this is necessary..
+            "usrquota"
+            "grpquota"
+          ];
+        };
+      };
+    };
+
+    quotas = {
+      enable = true;
+      fileSystems = {
+        "/mnt" = {
+          enable = true;
+          userquotas = {
+            root = {
+              enable = true;
+              block-softlimit = 100;
+              block-hardlimit = 200;
+              inode-softlimit = 300;
+              inode-hardlimit = 400;
+            };
+          };
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    out = machine.succeed("cat /etc/fstab")
+    assert "usrquota" in out
+    assert "grpquota" in out
+
+    machine.systemctl("cat set-disk-quotas.service")
+    machine.systemctl("start set-disk-quotas.service")
+      
+    machine.succeed("quotastats -a")
+    machine.succeed("quotastats -a")
+    machine.succeed("repquota -a")
+  '';
+})
