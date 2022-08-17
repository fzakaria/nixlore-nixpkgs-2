From: "penglei" <penglei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/boot: disk partition temporary mounting leaked
Date: Wed, 17 Aug 2022 07:27:39 +0000
Message-ID: <187072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187072
X-GitHub-Login: penglei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I want to install nixos to replace an existing debian system (In fact, it's a cloud vm).
The vm has only one storage device and partition(/dev/vda1) which mounted at `/`.
I downloaded the nixos iso file and stored it at `/nixos.iso`.
Then, I modified the existing grub configuration  by using the `findiso=/nixos.iso copytoram` options to boot a in-memory installer so that I could overwrite the /dev/vda1 partition to install nixos.

However, after the installer runs, I found that the /dev/vda1 partition is busy, which prevents me from installing nixos on the /dev/vda1 partition that can't be formatted (interrupted by device is busy).
```
menuentry nixos-installer {
  set isopath="/nixos.iso"
  set stage2init="/nix/store/***********/init"   #### inspect iso to get stage2Init path

  search --fs-uuid --set=installer_root MY_DISK_UUID
  loopback loop ($installer_root)$isopath
  linux (loop)/boot/bzImage findiso=$isopath copytoram init=$stage2init boot.shell_on_fail loglevel=4
  initrd ($installer_root)/boot/nixos-initrd
}
```
### Expected behavior

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187072
