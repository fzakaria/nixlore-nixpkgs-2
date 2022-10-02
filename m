From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/s3fs-fuse: init
Date: Sun, 02 Oct 2022 07:59:39 +0000
Message-ID: <194034.patch.add472cb4e9f@nixpkgs.nixlore.dev>
In-Reply-To: <194034@nixpkgs.nixlore.dev>
References: <194034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194034/commits/add472cb4e9f269dd21928c9916f8fae21590aff
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/module-list.nix                 |   1 +
 .../network-filesystems/s3fs-fuse.nix         | 104 ++++++++++++++++++
 2 files changed, 105 insertions(+)
 create mode 100644 nixos/modules/services/network-filesystems/s3fs-fuse.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a2c3010c0b..aa6d65aaf524 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1043,6 +1043,7 @@
   ./services/network-filesystems/orangefs/client.nix
   ./services/network-filesystems/orangefs/server.nix
   ./services/network-filesystems/rsyncd.nix
+  ./services/network-filesystems/s3fs-fuse.nix
   ./services/network-filesystems/samba-wsdd.nix
   ./services/network-filesystems/samba.nix
   ./services/network-filesystems/saunafs.nix
diff --git a/nixos/modules/services/network-filesystems/s3fs-fuse.nix b/nixos/modules/services/network-filesystems/s3fs-fuse.nix
new file mode 100644
index 000000000000..94ba022e60ea
--- /dev/null
+++ b/nixos/modules/services/network-filesystems/s3fs-fuse.nix
@@ -0,0 +1,104 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.s3fs-fuse;
+
+  mountModule = lib.types.submodule {
+    options = {
+      mountPoint = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          The point where to mount the s3 filesystem. (second argument to s3fs)
+        '';
+        example = ''
+          "/mnt/s3"
+        '';
+      };
+
+      bucket = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          The name of the bucket you want to mount. (first argument to s3fs)
+        '';
+      };
+
+      useChattr = lib.mkEnableOption null // {
+        description = ''
+          Whether to use chattr to make the mount point immutable.
+          This is useful to prevent files being written to the mount point when it is not mounted.
+        '';
+      };
+
+      options = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        description = ''
+          The options passed to the s3fs command
+        '';
+        example = ''
+          [
+            "passwd_file=/root/.passwd-s3fs"
+            "use_path_request_style"
+            "allow_other"
+            "url=https://s3.example.com/"
+          ]
+        '';
+      };
+    };
+  };
+in
+{
+  options = {
+    services.s3fs-fuse = {
+      enable = lib.mkEnableOption "s3fs-fuse mounts";
+
+      package = lib.mkPackageOption pkgs "s3fs" { example = [ "s3fs-fuse" ]; };
+
+      mounts = lib.mkOption {
+        type = lib.types.attrsOf mountModule;
+        description = ''
+          A set of the s3 filesystems you want to mount.
+          The name of the attribute is only used for naming the running service.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    systemd.services = lib.mapAttrs' (
+      name: mountSet:
+      let
+        mount = mountSet.mountPoint;
+        inherit (mountSet) bucket options;
+      in
+      lib.nameValuePair "s3fs-${name}" {
+        description = "S3FS mount";
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          ExecStartPre =
+            [
+              "${pkgs.coreutils}/bin/mkdir -m 0500 -pv ${mount}"
+            ]
+            ++ lib.optional mountSet.useChattr (
+              "${pkgs.e2fsprogs}/bin/chattr +i ${mount}" # make mount point immutable so that it is not accidentally deleted
+            );
+          ExecStart =
+            "${cfg.package}/bin/s3fs ${bucket} ${mount} -f "
+            + lib.concatMapStringsSep " " (opt: "-o ${opt}") options;
+          ExecStopPost = "-${pkgs.fuse}/bin/fusermount -u ${mount}";
+          KillMode = "process";
+          Restart = "on-failure";
+        };
+      }
+    ) cfg.mounts;
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ alexnortung ];
+  };
+}
