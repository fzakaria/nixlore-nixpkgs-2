From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] systemd-initrd: use pkgs.fakeNss, document why we need libnss_files.so
Date: Sun, 20 Mar 2022 08:04:13 +0000
Message-ID: <164943.patch.74bae067487b@nixpkgs.nixlore.dev>
In-Reply-To: <164943@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943/commits/74bae067487b1292edf5e97962de2bccb014ca15
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 2aeb6c5c965b..61f8334cc384 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -317,9 +317,6 @@ in {
           symlink = "/etc/systemd/system.conf";
         }
 
-        # TODO: Not sure why this needs to be here for the recovery shell to work
-        { object = "${pkgs.glibc}/lib/libnss_files.so"; }
-
         { object = config.environment.etc.os-release.source; symlink = "/etc/initrd-release"; }
         { object = config.environment.etc.os-release.source; symlink = "/etc/os-release"; }
         { object = fstab; symlink = "/etc/fstab"; }
@@ -332,10 +329,10 @@ in {
           object = pkgs.writeText "nixos.conf"
             (lib.concatStringsSep "\n" config.boot.initrd.kernelModules);
         }
-        {
-          object = builtins.toFile "passwd" "root:x:0:0:System Administrator:/root:/bin/bash";
-          symlink = "/etc/passwd";
-        }
+
+        { object = "${pkgs.fakeNss}/etc/passwd"; symlink = "/etc/passwd"; }
+        # so NSS can look up usernames
+        { object = "${pkgs.glibc}/lib/libnss_files.so"; }
         {
           object = builtins.toFile "shadow" "root:${config.boot.initrd.systemd.emergencyHashedPassword}:::::::";
           symlink = "/etc/shadow";
