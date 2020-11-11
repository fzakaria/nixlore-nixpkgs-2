From: "Le Zhang" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Force import non-root ZFS data pool
Date: Wed, 11 Nov 2020 00:58:57 +0000
Message-ID: <103374.patch.d9075e4627e1@nixpkgs.nixlore.dev>
In-Reply-To: <103374@nixpkgs.nixlore.dev>
References: <103374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103374/commits/d9075e4627e1870856fc33fbd3f7838718463d12
X-GitHub-Login: lzhang10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Data pool will be import with zpool -f when either
boot.zfs.forceImportAll is set, or zfs_force=1 kernel parameter is
given.
---
 nixos/modules/tasks/filesystems/zfs.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 9ca7c6fb3431..b465538fe35f 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -507,7 +507,17 @@ in
               Type = "oneshot";
               RemainAfterExit = true;
             };
-            script = (importLib {
+            script = concatStringsSep "\n" ([''
+            ZFS_FORCE="${optionalString cfgZfs.forceImportAll "-f"}"
+
+            for o in $(cat /proc/cmdline); do
+              case $o in
+                zfs_force|zfs_force=1)
+                  ZFS_FORCE="-f"
+                  ;;
+              esac
+            done
+            '']) + (importLib {
               # See comments at importLib definition.
               zpoolCmd="${packages.zfsUser}/sbin/zpool";
               awkCmd="${pkgs.gawk}/bin/awk";
