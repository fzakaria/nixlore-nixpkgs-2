From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Sun, 01 Jan 2023 20:44:55 +0000
Message-ID: <185085.c1368531292@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1368531292
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any other distros making use of `/run/initramfs/shutdown`? It'd be good to know how and when others generate the shutdown ramfs.

As of right now, Dracut-based (e.g. Fedora) and mkinitcpio-based (e.g. Arch) distros use a shutdown initramfs. initramfs-tools (e.g. Debian) does not currently have support for this

Dracut seems to use the initramfs it was booted with: https://github.com/dracutdevs/dracut/blob/10cf8e46f43a7a2094e4d861c1296db6af0e0fa1/dracut-initramfs-restore.sh#L30-L50
mkinitcpio generates one on the fly at shutdown time (like we currently do): https://github.com/archlinux/mkinitcpio/blob/f2aa2bd69216e99a792b9acc68824e4cdacb216b/systemd/mkinitcpio-generate-shutdown-ramfs.service#L14
