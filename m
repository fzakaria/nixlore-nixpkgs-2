From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot chroot to a different CPU architecture using `boot.binfmt.emulatedSystems`
Date: Wed, 16 Feb 2022 12:20:38 +0000
Message-ID: <160300.c1041433252@nixpkgs.nixlore.dev>
In-Reply-To: <160300@nixpkgs.nixlore.dev>
References: <160300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160300#issuecomment-1041433252
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't check if nixpkgs can build `qemu_full` statically - but even if we can, you'd still need to manually copy/bind-mount that closure into the chroot.

Manually copying isn't needed for other distributions as host, at least for Debian and Arch Linux I've tested.

```shellsession
root@debian:~# apt install qemu-user-static binfmt-support systemd-container
root@debian:~# mkdir /mnt/gentoo-arm64 && cd /mnt/gentoo-arm64
root@debian:/mnt/gentoo-arm64# wget https://bouncer.gentoo.org/fetch/root/all/releases/amd64/autobuilds/20220214T095322Z/stage3-amd64-systemd-20220214T095322Z.tar.xz
root@debian:/mnt/gentoo-arm64# tar xf stage3-arm64-systemd-20220213T235221Z.tar.xz
root@debian:/mnt/gentoo-arm64# systemd-nspawn -D /mnt/gentoo-arm64/ -M gentoo-arm64
Spawning container gentoo-arm64 on /mnt/gentoo-arm64.
Press ^] three times within 1s to kill container.
gentoo-arm64 ~ # 
```
