From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Wed, 04 Jan 2023 19:40:58 +0000
Message-ID: <208614.c1371342584@nixpkgs.nixlore.dev>
In-Reply-To: <208614@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#issuecomment-1371342584
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, thanks.

`grub2.passthru.tests.nixos-install-grub-uefi-spec` still failing on my end, it works if I disable the build of the NixOS documentation:
```diff
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 300f6602789..258411305b1 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -452,6 +452,7 @@ let
     extraConfig = ''
       environment.systemPackages = [ pkgs.grub2 ];
       boot.loader.grub.configurationName = "Home";
+      documentation.nixos.enable = false;
       specialisation.work.configuration = {
         boot.loader.grub.configurationName = lib.mkForce "Work";
 
```

Is this good enough for what we are trying to test?

For `grub2.passthru.tests.nixos-install-grub1` the error seems to come from soemthing else:
```
machine # updating GRUB 1 menu...
machine # installing the GRUB 1 boot loader on /dev/disk/by-id/scsi-0QEMU_QEMU_HARDDISK_drive1...
machine # [  111.029383] process 'store/m14gcv7hr5jzwm49dyyifa54vx3jamm5-grub-0.97-73/bin/grub' started with executable stack
machine # Probing devices to guess BIOS drives. This may take a long time.
machine # [  111.102785] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  111.103646] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # /nix/store/m14gcv7hr5jzwm49dyyifa54vx3jamm5-grub-0.97-73/sbin/grub-install: line 468: grub-probe: command not found
machine # Unknown partition table signature
machine # [  113.606769] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  113.607634] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  119.718740] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  119.719860] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  131.832669] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  131.833542] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  137.933613] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  137.934336] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  144.013657] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  144.014462] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  150.188611] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  150.189445] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  156.288559] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  156.289406] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  162.545476] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  162.546327] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  168.708465] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  168.709326] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  174.967421] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  174.968249] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  181.055388] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  181.056256] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  187.229321] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  187.230414] floppy: error 10 while reading block 0
machine # Unknown partition table signature
machine # [  193.377277] blk_update_request: I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
machine # [  193.378123] floppy: error 10 while reading block 0
machine # 
machine # 
machine #     GNU GRUB  version 0.97  (640K lower / 3072K upper memory)
machine # 
machine #        [ Minimal BASH-like line editing is supported.   For
machine #          the   first   word,  TAB  lists  possible  command
machine #          completions.  Anywhere else TAB lists the possible
machine #          completions of a device/filename. ]
machine # grub> root (hd0,1)
machine #  Filesystem type is ext2fs, partition type 0x83
machine # grub> setup  --stage2=/tmp/PXzqqrtILy/boot/grub/stage2 --prefix=/boot/grub (hd0)
machine #  Checking if "/boot/grub/stage1" exists... yes
machine #  Checking if "/boot/grub/stage2" exists... yes
machine #  Checking if "/boot/grub/e2fs_stage1_5" exists... yes
machine #  Running "embed /boot/grub/e2fs_stage1_5 (hd0)"... failed (this is not fatal)
machine #  Running "embed /boot/grub/e2fs_stage1_5 (hd0,1)"... failed (this is not fatal)
machine #  Running "install --stage2=/tmp/PXzqqrtILy/boot/grub/stage2 /boot/grub/stage1 (hd0) /boot/grub/stage2 p /boot/grub/menu.lst "... failed
machine # 
machine # Error 6: Mismatched or corrupt version of stage1/stage2
machine # grub> quit
machine # /nix/store/bgdk99syw9bfg45irav36na1jiyrkqfz-install-grub.pl: installation of GRUB on /dev/disk/by-id/scsi-0QEMU_QEMU_HARDDISK_drive1 failed: No such file or directory
```

The `line 468: grub-probe: command not found` does not seem expected.
