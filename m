From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Mon, 02 Oct 2023 18:47:59 +0000
Message-ID: <258571.c1743575746@nixpkgs.nixlore.dev>
In-Reply-To: <258571@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1743575746
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I'm not concerned with other distros; running nixos-rebuild on another distro is meaningless. When you chroot to a NixOS file system and run `systemd-run`, it will not work, because there is no systemd running in that chroot. The `systemd-run` command will fail to connect to a system manager and it will fail.

Tested after https://github.com/NixOS/nixpkgs/pull/258571/commits/2f6a7da9b111a9c617f0556f805ac694612a78a8:
- Newly created VM in Gnome Boxes with NixOS Live ISO
- Created a Ext4 filesystem, mounted it on `/mnt`
- `nixos-generate-config --root /mnt`
- `nixos-install --root /mnt`
- `nixos-enter` and `nixos-rebuild switch --verbose`

Result: the switch works and I can see the newly "Skipping systemd-run since it is not working in target host" message. It will fail later because of `busctl`, but this is unrelated to this branch because I can reproduce the same error in `master`.
