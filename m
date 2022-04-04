From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: systemd: initrd: add support for luks
Date: Mon, 04 Apr 2022 21:22:01 +0000
Message-ID: <167231.rc842151009@nixpkgs.nixlore.dev>
In-Reply-To: <167231.patch.31edcc699390@nixpkgs.nixlore.dev>
References: <167231@nixpkgs.nixlore.dev> <167231.patch.31edcc699390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167231#discussion_r842151009
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-systemd-udev.nix b/nixos/modules/system/boot/initrd-systemd-udev.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +      # Fix some paths in the standard udev rules.  Hacky.
> +      for i in $out/*.rules; do
> +        substituteInPlace $i \
> +          --replace \"/sbin/modprobe \"${pkgs.kmod}/bin/modprobe \
> +          --replace \"/sbin/mdadm \"${pkgs.mdadm}/sbin/mdadm \
> +          --replace \"/sbin/blkid \"${pkgs.util-linux}/sbin/blkid \
> +          --replace \"/bin/mount \"${pkgs.util-linux}/bin/mount \

This should probably be `systemd.util-linux`. It has a passthru value for the util-linux it was built with so that we can make sure to copy the same version into initrd.
