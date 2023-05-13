From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 6.1.3-unstable-2023-02-01 -> 6.3.1-unstable-2023-05-02
Date: Sat, 13 May 2023 01:11:33 +0000
Message-ID: <219446.c1546479911@nixpkgs.nixlore.dev>
In-Reply-To: <219446@nixpkgs.nixlore.dev>
References: <219446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219446#issuecomment-1546479911
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for what it is worth, I'm trying to install NixOS on bcachefs on a framework.

I've applied this PR with this patch:
```
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix
index 12feb2d96ec..363ff08a39a 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix
@@ -3,10 +3,14 @@
 { pkgs, ... }:
 
 {
-  imports = [ ./installation-cd-graphical-calamares.nix ];
+  imports = [ ./installation-cd-graphical-calamares.nix
+  ../../../nixos-hardware/framework/12th-gen-intel/default.nix
+  ];
 
   isoImage.edition = "gnome";
 
+  boot.supportedFilesystems = [ "bcachefs" ];
+
   services.xserver.desktopManager.gnome = {
     # Add Firefox and other tools useful for installation to the launcher
     favoriteAppsOverride = ''
diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index 9f32f85a61e..7fb023af564 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -50,8 +50,7 @@
 
   # Include support for various filesystems and tools to create / manipulate them.
   boot.supportedFilesystems =
-    [ "btrfs" "cifs" "f2fs" "jfs" "ntfs" "reiserfs" "vfat" "xfs" ] ++
-    lib.optional (lib.meta.availableOn pkgs.stdenv.hostPlatform config.boot.zfs.package) "zfs";
+    [ "btrfs" "cifs" "f2fs" "jfs" "ntfs" "reiserfs" "vfat" "xfs" ];
 
   # Configure host id for ZFS to work
```
on top of 897876e4c484f1e8f92009fd11b7d988a121a4e7 (origin/nixos-unstable), and these two commits cherry picked:
```
commit de413ee48b8e4bca311e1d9d5cc02a75853201cd (HEAD)
Author: PedroHLC ☭ <root@pedrohlc.com>
Date:   Sun May 7 12:46:06 2023 -0300

    bcachefs-tools: unstable-2023-01-31 -> unstable-2023-05-02

commit 1cd4e11131b4aff4b80942a60d6df5767aec45d9
Author: PedroHLC ☭ <root@pedrohlc.com>
Date:   Fri Mar 3 22:27:21 2023 -0300

    linuxKernel.kernels.linux_testing_bcachefs: 6.1.3-unstable-2023-02-01 -> 6.3.1-unstable-2023-05-02

```
(...and will report back if it works.)
