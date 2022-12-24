From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Sat, 24 Dec 2022 18:48:52 +0000
Message-ID: <207038.rc1056863332@nixpkgs.nixlore.dev>
In-Reply-To: <207038.rc1056862739@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.rc1056862739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056863332
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -1,3 +1,85 @@
> [...]
> +
> +This partition table type uses GPT and:
> +
> +- creates a "no filesystem" partition from 0 to 1MiB, set `bios_grub` flag on it ;
> +- creates an FAT32 ESP partition from 8MiB to specified `bootSize` parameter (256MiB by default), set it bootable ;
> +- creates a primary ext4 partition starting after the boot one and extending to the full disk image
> +
> +This partition could be booted by a BIOS able to understand GPT layouts and recognizing the MBR at the start.

I don't think I wrote something contrary to this, but good to write explicitly!
