From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swapDevices` doesn't create a proper swapfile on btrfs
Date: Wed, 09 Feb 2022 20:23:32 +0000
Message-ID: <156829.c1034159729@nixpkgs.nixlore.dev>
In-Reply-To: <156829@nixpkgs.nixlore.dev>
References: <156829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156829#issuecomment-1034159729
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie brilliant, that helped me solve my issue.
While your script didn't work out for me, I was able to adjust it so it did.

I noticed the following warning when running your script:
```
mkswap: /mnt/.swap/swapfile contains holes or other unsupported extents.
        This swap file can be rejected by kernel on swap activation!
        Use --verbose for more details.
```

So, I searched for this and found the following note on ArchWiki:

> Note: Using dd to allocate a swap file is the most portable solution, see [swapon(8) § Files with holes](https://man.archlinux.org/man/swapon.8#Files_with_holes) for details.

— https://wiki.archlinux.org/title/swap#Swap_file

Replacing `fallocate` with `dd` made the warning disappear for me but running `swapon` still failed with `swapon: /mnt/.swap/swapfile: swapon failed: Invalid argument`. Then I compared the script to what I've used in [my partitioning script so far ](https://gitlab.com/felschr/nixos-config/-/blob/2330efa42fd7bd58298dd130ed87ba74abfd63b7/scripts/setup-partitions) and noticed that I used `truncate` instead of `touch` to create the empty swapfile.

The full script I ended up with:
```sh
#!/usr/bin/env bash

set -Eeuf -o pipefail
set -x

main() {
  umount -R /mnt/.swap || true
  mkdir -p /mnt/.swap
  mount -o subvol=@swap,noatime /dev/mapper/enc /mnt/.swap
  truncate -s 0 /mnt/.swap/swapfile
  chattr +C /mnt/.swap/swapfile
  btrfs property set /mnt/.swap/swapfile compression none
  dd if=/dev/zero of=/mnt/.swap/swapfile bs=1M count=8192 status=progress
  chmod 0600 /mnt/.swap/swapfile
  mkswap /mnt/.swap/swapfile
}
main "$@"
```
