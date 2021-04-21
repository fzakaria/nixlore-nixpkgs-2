From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] systemd-initrd: Cleanup some systemd units
Date: Wed, 21 Apr 2021 01:45:21 +0000
Message-ID: <120015.patch.c6041543853c@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015/commits/c6041543853c135a1343b7adba5eef1b890933bf
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd-units.nix | 25 ++++++++++-----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/system/boot/systemd-units.nix b/nixos/modules/system/boot/systemd-units.nix
index 2ed83b375996..70a81967a4a9 100644
--- a/nixos/modules/system/boot/systemd-units.nix
+++ b/nixos/modules/system/boot/systemd-units.nix
@@ -3,29 +3,28 @@
 runCommand "systemd-units" { } ''
   set -euo pipefail
   mkdir $out
-  (cd ${systemd}/example/systemd; find . -type f) | while read -r f; do
+  (cd ${systemd}/example/systemd; find . -type f -o -type l) | while read -r f; do
     mkdir -p $out/$(dirname "$f")
-    cp "${systemd}/example/systemd/$f" "$out/$f"
+    cp -d "${systemd}/example/systemd/$f" "$out/$f"
   done
 
-  # TODO: I believe much of this can be fixed by using -type l and cp -d above,
-  # but that brings a lot more units with a lot more problems.
   mkdir $out/system/initrd.target.wants
-  ln -s ../systemd-udevd.service $out/system/initrd.target.wants/systemd-udevd.service
-  ln -s ../systemd-modules-load.service $out/system/initrd.target.wants/systemd-modules-load.service
-  ln -s ../systemd-journald.service $out/system/initrd.target.wants/systemd-journald.service
-  ln -s ../systemd-ask-password-console.service $out/system/initrd.target.wants/systemd-ask-password-console.service
-  ln -s ../systemd-vconsole-setup.service $out/system/initrd.target.wants/systemd-vconsole-setup.service
-  ln -s ../systemd-udev-settle.service $out/system/initrd.target.wants/systemd-udev-settle.service
-  ln -s ../systemd-udev-trigger.service $out/system/initrd.target.wants/systemd-udev-trigger.service
-  mkdir $out/system/sysinit.target.wants
-  ln -s ../cryptsetup.target $out/system/sysinit.target.wants
 
   # For some reason, running 'udevadm info --cleanup-db' in initrd causes
   # LUKS devices to get SYSTEMD_READY=0 in stage 2 (but not other devices)
   # which prevents LUKS encrypted file systems from being mounted in stage 2.
   rm $out/system/initrd-udevadm-cleanup-db.service
 
+  ln -s ../plymouth-start.service $out/system/initrd.target.wants/plymouth-start.service
+
+  rm $out/system/proc-sys-fs-binfmt_misc.automount
+  rm $out/system/systemd-random-seed.service
+  rm $out/system/systemd-update-utmp.service
+  rm $out/system/systemd-update-done.service
+  rm $out/system/systemd-sysctl.service
+  rm $out/system/systemd-hwdb-update.service
+
+  rm $out/system/default.target
   ln -s initrd.target $out/system/default.target
 
   ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: u: ''
