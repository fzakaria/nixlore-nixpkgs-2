From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of extra-utils (in stage-1) fails
Date: Thu, 01 Dec 2022 16:13:13 +0000
Message-ID: <203780.c1334010536@nixpkgs.nixlore.dev>
In-Reply-To: <203780@nixpkgs.nixlore.dev>
References: <203780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203780#issuecomment-1334010536
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**TL;DR: I spotted two things that I think might be problems:**
1. The condition evaluates to false, so `copy_bin_and_libs` isn't executed, and
2. Even if I fix that, the file that `libext2fs.so.2` is supposed to be a copy of is empty.

---

I added some debug like so:
```
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 28c76fb169f..04bcd7c6e2f 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -170,11 +170,14 @@ let
       EOF
       chmod +x $out/bin/modprobe-kernel
 
+      echo "DEBUG 1"
       # Copy resize2fs if any ext* filesystems are to be resized
       ${optionalString (any (fs: fs.autoResize && (lib.hasPrefix "ext" fs.fsType)) fileSystems) ''
+        echo "DEBUG 2"
         # We need mke2fs in the initrd.
         copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/resize2fs
       ''}
+      echo "DEBUG 3"
 
       # Copy multipath.
       ${optionalString config.services.multipath.enable ''
```
With this change, in the log I see "DEBUG 1" immediately followed by "DEBUG 3", so **`copy_bin_and_libs` isn't executed** and I get the same error about

Assuming it's supposed to be executed, I made it unconditional like so:
```
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 28c76fb169f..a7ae8673b1b 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -170,11 +170,14 @@ let
       EOF
       chmod +x $out/bin/modprobe-kernel
 
+      echo "DEBUG 1"
       # Copy resize2fs if any ext* filesystems are to be resized
-      ${optionalString (any (fs: fs.autoResize && (lib.hasPrefix "ext" fs.fsType)) fileSystems) ''
+      ${optionalString true ''
+        echo "DEBUG 2"
         # We need mke2fs in the initrd.
         copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/resize2fs
       ''}
+      echo "DEBUG 3"
 
       # Copy multipath.
       ${optionalString config.services.multipath.enable ''
```
Whereupon I got this:
```
DEBUG 1
DEBUG 2
'/nix/store/y3vci6gggcl2z46dkgajvixxpfvvybky-e2fsprogs-1.46.5-bin/sbin/resize2fs' -> '/nix/store/0m7ip6w7n8ajr5ixl5i93d1kw1dv3w6r-extra-utils/bin/resize2fs'
DEBUG 3
<snip>
'/nix/store/47hjj5alk43aws4z7zpps1ngi9fggh0j-e2fsprogs-1.46.5/lib/libext2fs.so.2.4' -> '/nix/store/0m7ip6w7n8ajr5ixl5i93d1kw1dv3w6r-extra-utils/lib/libext2fs.so.2'
<snip>
patching /nix/store/0m7ip6w7n8ajr5ixl5i93d1kw1dv3w6r-extra-utils/lib/libext2fs.so.2...
patchelf: missing ELF header
error: builder for '/nix/store/nfmc29l8m3i5milq7fxfj1w0fqay8iyb-extra-utils.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/q5kknxc1s4lnaj7fcym2pbi76dxqh28x-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nvincmq47m5lvlg4a6d0spn46rkpjydj-initrd-linux-5.15.80.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-hplip-3.22.6.drv-15/hplip-3.22.6': Directory not empty
error: 1 dependencies of derivation '/nix/store/5h02ncqkw3mgpnxcs3cm5mdrqwsk7i53-nixos-system-wombat11k-23.05.git.c79f09b7e5bM.drv' failed to build
```
So if I understand this correctly, `libext2fs.so.2` is supposed to be a copy of the file below, which is empty:
```
❯ ls -l /nix/store/47hjj5alk43aws4z7zpps1ngi9fggh0j-e2fsprogs-1.46.5/lib/libext2fs.so.2.4
-r-xr-xr-x 1 root root 0 Jan  1  1970 /nix/store/47hjj5alk43aws4z7zpps1ngi9fggh0j-e2fsprogs-1.46.5/lib/libext2fs.so.2.4
```
