From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: don't assume virtio0 is using local-lvm storage
Date: Sat, 01 Apr 2023 22:35:16 +0000
Message-ID: <224171.c1493146268@nixpkgs.nixlore.dev>
In-Reply-To: <224171@nixpkgs.nixlore.dev>
References: <224171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224171#issuecomment-1493146268
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, I am able to reproduce the issue now. I was using the UI to restore the backup earlier.

```
root@pve:~# qm create 205 --archive ./vzdump-qemu-nixos-23.05pre-git.vma.zst
restore vma archive: zstd -q -d -c /root/vzdump-qemu-nixos-23.05pre-git.vma.zst | vma extract -v -r /var/tmp/vzdumptmp8564.fifo - /var/tmp/vzdumptmp8564
CFG: size: 289 name: qemu-server.conf
DEV: dev_id=1 size: 2591031296 devname: drive-virtio0
CTIME: Sun Apr  2 03:53:35 2023
error before or during data restore, some or all disks were not completely restored. VM 205 state is NOT cleaned up.
command 'set -o pipefail && zstd -q -d -c /root/vzdump-qemu-nixos-23.05pre-git.vma.zst | vma extract -v -r /var/tmp/vzdumptmp8564.fifo - /var/tmp/vzdumptmp8564' failed: storage 'local-lvm' does not exist
```
Passing storage explicitly works
```
root@pve:~# qm create 206 --archive ./vzdump-qemu-nixos-23.05pre-git.vma.zst --storage local-zfs
restore vma archive: zstd -q -d -c /root/vzdump-qemu-nixos-23.05pre-git.vma.zst | vma extract -v -r /var/tmp/vzdumptmp8675.fifo - /var/tmp/vzdumptmp8675
CFG: size: 289 name: qemu-server.conf
DEV: dev_id=1 size: 2591031296 devname: drive-virtio0
CTIME: Sun Apr  2 03:53:35 2023
new volume ID is 'local-zfs:vm-206-disk-0'
map 'drive-virtio0' to '/dev/zvol/rpool/data/vm-206-disk-0' (write zeros = 0)
progress 1% (read 25952256 bytes, duration 1 sec)
progress 2% (read 51838976 bytes, duration 1 sec)
```
