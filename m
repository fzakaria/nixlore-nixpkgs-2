From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_plymouth:_unstable-2021-10-18_=E2=86=92_22.02.1?= =?utf-8?q?22?=
Date: Thu, 27 Oct 2022 00:45:32 +0000
Message-ID: <183024.c1292820870@nixpkgs.nixlore.dev>
In-Reply-To: <183024@nixpkgs.nixlore.dev>
References: <183024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183024#issuecomment-1292820870
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:see_no_evil: Ugh, now I am not sure.., on 0fa0c3e330ef3bb3ff377d622c5605d44a5524c7 I am getting

This failure
```
error: builder for '/nix/store/1ki2a354v9wnf1m5c4cz8bhljfcjr6f8-extra-utils.drv' failed with exit code 1;
       last 10 log lines:
       > '/nix/store/34ds5i1ig7dywpp2cz2hgz0b3kg6r3cx-e2fsprogs-1.46.5-bin/sbin/tune2fs' -> '/nix/store/nivb163s8p1frsnyfnxd0rj1pi2hs73d-extra-utils/bin/tune2fs'
       > '/nix/store/nivb163s8p1frsnyfnxd0rj1pi2hs73d-extra-utils/bin/fsck.ext2' -> 'e2fsck'
       > '/nix/store/nivb163s8p1frsnyfnxd0rj1pi2hs73d-extra-utils/bin/fsck.ext3' -> 'e2fsck'
       > '/nix/store/nivb163s8p1frsnyfnxd0rj1pi2hs73d-extra-utils/bin/fsck.ext4' -> 'e2fsck'
       > '/nix/store/qfr2ka77cjvlp0x3k2ljivi8jsbb9dnw-btrfs-progs-6.0/bin/btrfs' -> '/nix/store/nivb163s8p1frsnyfnxd0rj1pi2hs73d-extra-utils/bin/btrfs'
       > '/nix/store/nivb163s8p1frsnyfnxd0rj1pi2hs73d-extra-utils/bin/btrfsck' -> 'btrfs'
       > '/nix/store/nivb163s8p1frsnyfnxd0rj1pi2hs73d-extra-utils/bin/fsck.btrfs' -> 'btrfsck'
       > '/nix/store/q8qc4mly1ykp2lasdp3ymln6w3a9f0kj-plymouth-22.02.122/bin/plymouth' -> '/nix/store/nivb163s8p1frsnyfnxd0rj1pi2hs73d-extra-utils/bin/plymouth'
       > '/nix/store/q8qc4mly1ykp2lasdp3ymln6w3a9f0kj-plymouth-22.02.122/bin/plymouthd' -> '/nix/store/nivb163s8p1frsnyfnxd0rj1pi2hs73d-extra-utils/bin/plymouthd'
       > cp: cannot stat '/nix/store/98vd559q91wc6kzfzw46plhfi4msdqas-plymouth-themes/share/plymouth/themes/spinfinity/header-image.png': No such file or directory
       For full logs, run 'nix log /nix/store/1ki2a354v9wnf1m5c4cz8bhljfcjr6f8-extra-utils.drv'.
error: 1 dependencies of derivation '/nix/store/3x8pdll0zc77b4g3xvrw2i3gxzjpsmq4-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lh69bvl1dmjcrdd63ddj0czxarslchka-initrd-linux-5.15.74.drv' failed to build
```
Looks like it fails at

https://github.com/NixOS/nixpkgs/blob/0fa0c3e330ef3bb3ff377d622c5605d44a5524c7/nixos/modules/system/boot/plymouth.nix#L253-L256
