From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos: initrd-systemd-udev: use systemd.util-linux instead of pkgs.util-linux
Date: Mon, 04 Apr 2022 20:33:55 +0000
Message-ID: <167231.patch.31edcc699390@nixpkgs.nixlore.dev>
In-Reply-To: <167231@nixpkgs.nixlore.dev>
References: <167231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167231/commits/31edcc6993905646c5bbf579675a7018412527e4
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-systemd-udev.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-systemd-udev.nix b/nixos/modules/system/boot/initrd-systemd-udev.nix
index bda4e6dd6b23..2594046a274c 100644
--- a/nixos/modules/system/boot/initrd-systemd-udev.nix
+++ b/nixos/modules/system/boot/initrd-systemd-udev.nix
@@ -40,8 +40,8 @@ let
         substituteInPlace $i \
           --replace \"/sbin/modprobe \"${pkgs.kmod}/bin/modprobe \
           --replace \"/sbin/mdadm \"${pkgs.mdadm}/sbin/mdadm \
-          --replace \"/sbin/blkid \"${pkgs.util-linux}/sbin/blkid \
-          --replace \"/bin/mount \"${pkgs.util-linux}/bin/mount \
+          --replace \"/sbin/blkid \"${systemd.util-linux}/sbin/blkid \
+          --replace \"/bin/mount \"${systemd.util-linux}/bin/mount \
           --replace /usr/bin/readlink ${pkgs.coreutils}/bin/readlink \
           --replace /usr/bin/basename ${pkgs.coreutils}/bin/basename
       done
@@ -133,7 +133,7 @@ in
 
   config = {
     boot.initrd.systemd = {
-      udev.path = [ pkgs.coreutils pkgs.gnused pkgs.gnugrep pkgs.util-linux udev ];
+      udev.path = [ pkgs.coreutils pkgs.gnused pkgs.gnugrep systemd.util-linux udev ];
 
       contents = {
         "/etc/udev/rules.d".source = udevRules;
@@ -142,8 +142,8 @@ in
       storePaths = [
         "${pkgs.kmod}/bin/modprobe"
         "${pkgs.mdadm}/sbin/mdadm"
-        "${pkgs.util-linux}/sbin/blkid"
-        "${pkgs.util-linux}/bin/mount"
+        "${systemd.util-linux}/sbin/blkid"
+        "${systemd.util-linux}/bin/mount"
         "${pkgs.coreutils}/bin/readlink"
         "${pkgs.coreutils}/bin/basename"
       ];
