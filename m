From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EFI improvements for qemu-vm.nix
Date: Sat, 04 Jul 2020 00:11:55 +0000
Message-ID: <90280.rc449722427@nixpkgs.nixlore.dev>
In-Reply-To: <90280.rc449690054@nixpkgs.nixlore.dev>
References: <90280@nixpkgs.nixlore.dev> <90280.rc449690054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90280#discussion_r449722427
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -99,10 +106,14 @@ let
> [...]
> +        NIX_EFI_VARS=$(readlink -f ''${NIX_EFI_VARS:-${cfg.efiVars}})
> +
>          ${if cfg.useEFIBoot then ''
> -          # VM needs a writable flash BIOS.
> -          cp ${bootDisk}/bios.bin $TMPDIR || exit 1
> -          chmod 0644 $TMPDIR/bios.bin || exit 1
> +          # VM needs writable EFI vars
> +          if ! test -e "${cfg.efiVars}"; then

Just an oversight on my part. Fixed.
