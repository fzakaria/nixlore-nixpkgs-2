From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Name initrd-secrets by system, not by initrd
Date: Sat, 21 Jan 2023 17:21:52 +0000
Message-ID: <209156.rc1083313323@nixpkgs.nixlore.dev>
In-Reply-To: <209156.rc1062449414@nixpkgs.nixlore.dev>
References: <209156@nixpkgs.nixlore.dev> <209156.rc1062449414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209156#discussion_r1083313323
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -152,9 +152,11 @@ let
> [...]
> -        # Create a writable copy/snapshot of the boot disk.
> -        # A writable boot disk can be booted from automatically.
> -        ${qemu}/bin/qemu-img create -f qcow2 -F qcow2 -b ${bootDisk}/disk.img "$TMPDIR/disk.img"
> +        if ! test -e "$TMPDIR/disk.img"; then
> +          # Create a writable copy/snapshot of the boot disk.
> +          # A writable boot disk can be booted from automatically.
> +          ${qemu}/bin/qemu-img create -f qcow2 -F qcow2 -b ${bootDisk}/disk.img "$TMPDIR/disk.img"
> +        fi

Done.
