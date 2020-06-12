From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extlinux doesn't install from nixos-rebuild
Date: Fri, 12 Jun 2020 11:22:56 +0000
Message-ID: <90182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90182
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using btrfs with Grub on a disk without partition, like on a VM, Grub 2.0.4 no longer fits in the first 64 sectors of the disk due to the zstd module that was added.

**To Reproduce**
Steps to reproduce the behavior:
1. Create a VM with the whole /dev/vda as btrfs filesystem
2. Upgrade to NixOS 20.03
3. Grub install will fail with
  ```
  /nix/store/zr1q8nrs7gz34jv3sa1v631p9qmmqxsi-grub-2.04/sbin/grub-install: warning: your core.img is unusually large.  It won't fit in the embedding area.
  /nix/store/zr1q8nrs7gz34jv3sa1v631p9qmmqxsi-grub-2.04/sbin/grub-install: error: filesystem `btrfs' doesn't support blocklists.
  /nix/store/99khiw68zl07hj1axp2mwaz1c3v5c6mk-install-grub.pl: installation of GRUB on /dev/vda failed
  ```

subsequent booting fails because the new grub modules were already copied in /boot.

**Additional context**

On the Grub mailinglist someone posted a patch to disable zstd but that wasn't accepted; consensus was to use ExtLinux and chainload grub.

https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00025.html

**Path forward**

I'm now using ExtLinux, but there's no automatic installation of the boot sector, and I had to do `extlinux -i /boot/extlinux` manually.

I think just having extlinux as a grub alternative would be ok. EFI is not an option, and partitioning the disk while the btrfs filesystem takes up the whole disk is also not an option.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: grub2
# a list of nixos modules affected by the problem
module: boot.loader.grub
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90182
