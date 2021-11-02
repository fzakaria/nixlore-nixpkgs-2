From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Tue, 02 Nov 2021 15:50:37 +0000
Message-ID: <144013.c957869472@nixpkgs.nixlore.dev>
In-Reply-To: <144013@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#issuecomment-957869472
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/src/nixpkgs]$ nixos-generate -I nixpkgs=/home/illustris/src/nixpkgs --format proxmox
these derivations will be built:
  /nix/store/7mk1007hlw0hlmyq7r1icxr9cj6yq4wd-nixos-version.drv
  /nix/store/xljddk6l1sxv2l5g9vscrj8vgqs0km9p-system-path.drv
.
.
.
copying path '/nix/store/h32aczyfk7ny9xwn896jrzf66pra082c-nixos-system-nixos-21.11.git.d41882c7b98M' to 'local'...
copying channel...
installation finished!
Automatic disk size...
.
.
.
copying staging root to image...
[    0.000000] Linux version 5.3.0 (nixbld@) (gcc version 10.3.0 (GCC)) #1 Sun Sep 26 23:47:23 UTC 2021
[    0.000000] memblock address range: 0x7fffe9c00000 - 0x7fffeffff000
.
.
.
Setting time filesystem last checked to Tue Nov  2 15:00:57 2021

[    2.879753] reboot: Power down
vzdump-qemu-nixos-21.11.git.d41882c7b98M.vma : 26.02%   (2542638080 => 661603014 bytes, vzdump-qemu-nixos-21.11.git.d41882c7b98M.vma.zst)
/nix/store/iac3ibazad7xahi6dw8z364907jxd734-proxmox-nixos-21.11.git.d41882c7b98M/vzdump-qemu-nixos-21.11.git.d41882c7b98M.vma.zst

[nix-shell:~/src/nixpkgs]$ zstd -d /nix/store/iac3ibazad7xahi6dw8z364907jxd734-proxmox-nixos-21.11.git.d41882c7b98M/vzdump-qemu-nixos-21.11.git.d41882c7b98M.vma.zst -o ./vzdump-qemu-nixos-21.11.git.d41882c7b98M.vma

[nix-shell:~/src/nixpkgs]$ nix-shell -I nixpkgs=$(pwd) -p 'qemu.overrideAttrs ( super: {patches = super.patches ++ [ /home/illustris/src/proxmox/pve-qemu/debian/patches/pve/0025-PVE-Backup-add-vma-backup-format-code.patch ]; buildInputs = super.buildInputs ++ [ libuuid ];})'

[nix-shell:~/src/nixpkgs]$ vma list ./vzdump-qemu-nixos-21.11.git.d41882c7b98M.vma
CFG: size: 285 name: qemu-server.conf
DEV: dev_id=1 size: 4107272192 devname: drive-virtio0
CTIME: Tue Nov  2 20:31:03 2021

[nix-shell:~/src/nixpkgs]$ rsync -avzh --progress /nix/store/iac3ibazad7xahi6dw8z364907jxd734-proxmox-nixos-21.11.git.d41882c7b98M/vzdump-qemu-nixos-21.11.git.d41882c7b98M.vma.zst root@cube:/var/lib/vz/dump/
sending incremental file list
vzdump-qemu-nixos-21.11.git.d41882c7b98M.vma.zst
        661.60M 100%  110.90MB/s    0:00:05 (xfr#1, to-chk=0/1)

sent 661.88M bytes  received 35 bytes  101.83M bytes/sec
total size is 661.60M  speedup is 1.00

[nix-shell:~/src/nixpkgs]$ ssh root@cube
.
.
root@cube:~# qmrestore /var/lib/vz/dump/vzdump-qemu-nixos-21.11.git.d41882c7b98M.vma.zst 500 --unique true
restore vma archive: zstd -q -d -c /var/lib/vz/dump/vzdump-qemu-nixos-21.11.git.d41882c7b98M.vma.zst | vma extract -v -r /var/tmp/vzdumptmp17409.fifo - /var/tmp/vzdumptmp17409
CFG: size: 285 name: qemu-server.conf
DEV: dev_id=1 size: 4107272192 devname: drive-virtio0
CTIME: Tue Nov  2 20:31:03 2021
  Rounding up size to full physical extent <3.83 GiB
  WARNING: You have not turned on protection against thin pools running out of space.
  WARNING: Set activation/thin_pool_autoextend_threshold below 100 to trigger automatic extension of thin pools before they get full.
  Logical volume "vm-500-disk-0" created.
  WARNING: Sum of all thin volume sizes (245.83 GiB) exceeds the size of thin pool pve/data and the size of whole volume group (232.38 GiB).
new volume ID is 'local-lvm:vm-500-disk-0'
map 'drive-virtio0' to '/dev/pve/vm-500-disk-0' (write zeros = 0)
progress 1% (read 41091072 bytes, duration 0 sec)
.
.
.
progress 100% (read 4107272192 bytes, duration 6 sec)
total bytes read 4107272192, sparse bytes 1565200384 (38.1%)
space reduction due to 4K zero blocks 0.637%
rescan volumes...
VM 500 (virtio0): size of disk 'local-lvm:vm-500-disk-0' updated from 0T to 3920M
root@cube:~# qm start 500; qm terminal 500
starting serial terminal on interface serial0 (press Ctrl+O to exit)

<<< NixOS Stage 1 >>>

loading module dm_mod...
running udev...
Starting version 249.4
.
.
.
[  OK  ] Reached target Multi-User System.


<<< Welcome to NixOS 21.11.git.d41882c7b98M (x86_64) - ttyS0 >>>

Run 'nixos-help' for the NixOS manual.

nixos login: root (automatic login)


[root@nixos:~]#
```
