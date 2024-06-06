From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: installation hard-fails when no bootloader was previously installed
Date: Thu, 06 Jun 2024 20:47:59 +0000
Message-ID: <201677.c2153382590@nixpkgs.nixlore.dev>
In-Reply-To: <201677@nixpkgs.nixlore.dev>
References: <201677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201677#issuecomment-2153382590
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this after effectively `dd if=/dev/zero of=/dev/sda` where sda is gpt partitioned with 2G partition, formatted vfat for /boot and the rest is btrfs. I caught it pretty quickly so don't feel too bad (and can reinstall if needed). I was able to recover by using gdisk to recover the main headers/table from the backup. Then had btrfs check and repair itself. Finally I created a new vfat on /dev/sda1 and figured `nixos-switch` would do the trick. It did not, and I did not want to reboot or otherwise run `nixos-install`. Once I found this issue adding `--install-bootloader` seems to get me back to a fully working setup.

Just wanted to add a data point that this behaviour isn't a problem just for change in bootloader. I want to echo @Shados' point re:
> In the context of Nix and NixOS it is quite surprising to me that nixos-rebuild isn't effectively idempotent if using systemd-boot.
