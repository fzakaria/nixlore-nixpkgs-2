From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: switch to release tarball & fix cross shebang
Date: Tue, 30 Nov 2021 01:19:44 +0000
Message-ID: <147560.c982191042@nixpkgs.nixlore.dev>
In-Reply-To: <147560@nixpkgs.nixlore.dev>
References: <147560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147560#issuecomment-982191042
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git bisect says yes. Log output is this:
```
machine # building '/nix/store/3s5r35dr4i39148wycdi878n7jbrxznv-stage-1-init.sh.drv'...
machine # checking syntax
machine # building '/nix/store/48abbgal241s714fpgldngbbk2hg7x6w-initrd-linux-5.10.81.drv'...
machine # 121297 blocks
machine # building '/nix/store/1fizlmy99ik6pwjyyzrdsb3z2zcgwq3z-nixos-system-nixos-22.05pre-git.drv'...
machine # /nix/store/h2hwn3kas58vlsqhbjf7ndyqzjx92vhq-nixos-system-nixos-22.05pre-git
machine # copying channel...
machine # installing the boot loader...
machine # setting up /etc...
machine # /etc/tmpfiles.d/journal-nocow.conf:26: Failed to resolve specifier: uninitialized /etc detected, skipping
machine # All rules containing unresolvable specifiers will be skipped.
machine # updating GRUB 2 menu...
machine # installing the GRUB 2 boot loader on /dev/vda...
machine # Installing for i386-pc platform.
machine # Installation finished. No error reported.
machine # installation finished!
(302.08 seconds)
(302.08 seconds)
Do it again to make sure it's idempotent
machine: must succeed: nixos-install < /dev/null >&2
machine # building the configuration in /mnt/etc/nixos/configuration.nix...
machine # /nix/store/h2hwn3kas58vlsqhbjf7ndyqzjx92vhq-nixos-system-nixos-22.05pre-git
machine # copying channel...
machine # installing the boot loader...
machine # setting up /etc...
machine # /etc/tmpfiles.d/journal-nocow.conf:26: Failed to resolve specifier: uninitialized /etc detected, skipping
machine # All rules containing unresolvable specifiers will be skipped.
machine # updating GRUB 2 menu...
machine # installing the GRUB 2 boot loader on /dev/vda...
machine # Installing for i386-pc platform.
machine # /nix/store/4ppwb83yj9jgn8yds811142bblm0cadk-grub-2.06/sbin/grub-install: error: cannot copy `/nix/store/4ppwb83yj9jgn8yds811142bblm0cadk-grub-2.06/share/locale/en@piglatin/LC_MESSAGES/grub.mo' to `/boot/grub/locale/en@piglatin.mo': No space left on device.
machine # /nix/store/5fpw2zwv6a03l9ydmh797jhd5ivk93fy-install-grub.pl: installation of GRUB on /dev/vda failed: No such file or directory
machine: output:
Test "Do it again to make sure it's idempotent" failed with error: "command `nixos-install < /dev/null >&2` failed (exit code 1)"
cleanup
kill machine (pid 8)
machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/5bh6rpya1ar6l49vrhx1rg58dsa42906-python3-3.9.6/bin/python3)
(0.19 seconds)
builder for '/nix/store/xayylcc8j5xs4bkcrfj60083nmsy0m06-vm-test-run-installer-separateBoot.drv' failed with exit code 1
```
Looks like the fix would just be increasing the size of this volume. I converted #147949 to a draft, so it doesn't get merged and also blocks 21.11.
