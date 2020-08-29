From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Sat, 29 Aug 2020 17:48:54 +0000
Message-ID: <96479.c683321913@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-683321913
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did dig a bit further on the
```
machine: [   27.947257] systemd-udevd[443]: dm-0: Conflicting device node '/dev/mapper/cryptroot' found, link to '/dev/dm-0' will not be created.
```
log line from https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-683217713. Thanks @jpdoyle for this!

Turns out, after the test runs the `cryptsetup luksOpen` command, *a block device file* with the same major and minor as `/dev/dm-0` is created in `/dev/mapper/cryptroot`.

Instead, `/dev/mapper/cryptroot` should be a *symlink* to `../dm-0` (according to `10-dm.rules` from the `lvm2` package, which is present in `/etc/udev/rules.d`.

The error message we saw is udev tripping over the following line in there:
> ENV{DM_UDEV_DISABLE_DM_RULES_FLAG}!="1", ENV{DM_NAME}=="?*", SYMLINK+="mapper/$env{DM_NAME}"

udev doesn't want to replace the device file with a symlink, and just keeps things as-is (which causes the warning in dmesg).

I tried manually changing `/dev/mapper/cryptroot` back to a symlink, which got `nixos-generate-config` to properly detect things, `dm_crypt` being added to initrd, and `boot-after-install` to succeed booting:
```
From 235294b8b60ebd0233a3a10e01ce32e9f4e4527a Mon Sep 17 00:00:00 2001
From: Florian Klink <flokli@flokli.de>
Date: Sat, 29 Aug 2020 19:45:50 +0200
Subject: [PATCH] nixosTests.installer: workaround /dev/mapper/cryptroot not
 being a symlink to /dev/dm-0

For some reason, cryptsetup luksOpen currently causes a device node to
be created in /dev/mapper/cryptroot, not a symlink to /dev/dm-0, which
causes nixos-generate-config to not detect the crypt device (and by
this, not shipping dm_crypt inside initrd, failing boot).

See https://github.com/NixOS/nixpkgs/issues/96479
---
 nixos/tests/installer.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index f64e4101d45..ec5369d858e 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -358,6 +358,12 @@ let
             "modprobe dm_mod dm_crypt",
             "echo -n supersecret | cryptsetup luksFormat ${luksFormatOpts} -q /dev/vda3 -",
             "echo -n supersecret | cryptsetup luksOpen --key-file - /dev/vda3 cryptroot",
+            # TODO: for some reason, above command causes a device node to be
+            # created in /dev/mapper/cryptroot, not a symlink to /dev/dm-0,
+            # which causes nixos-generate-config to not detect the crypt device
+            # (and by this, not shipping dm_crypt inside initrd, failing boot)
+            # see https://github.com/NixOS/nixpkgs/issues/96479
+            "ln -sfn ../dm-0 /dev/mapper/cryptroot",
             "mkfs.ext3 -L nixos /dev/mapper/cryptroot",
             "mount LABEL=nixos /mnt",
             "mkfs.ext3 -L boot /dev/vda1",
-- 
2.28.0

```
I still don't fully understand
 - how the device node is created (is it the `cryptsetup` binary, or some library code it's linked against (libdevmapper from lvm2), or another udev rule we don't want to have, or something else?)
 - if this is intended behaviour. I will check a bit how things look on NixOS systems before the systemd-cryptsetup commit, as well as other distros.
 - If we can improve `nixos-generate-config` to still detect things properly if these are just device nodes, and not symlinks.

i propose applying above patch to `master` and `staging(-next)` to unblock channels, but we need to better understand and apply more fixes until the 20.09 release - `nixos-generate-config` might not create a bootable `hardware-configuration.nix` currently.
