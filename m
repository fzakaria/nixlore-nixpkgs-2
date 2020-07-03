From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EFI improvements for qemu-vm.nix
Date: Fri, 03 Jul 2020 19:37:53 +0000
Message-ID: <90280.rc449690054@nixpkgs.nixlore.dev>
In-Reply-To: <90280.patch.0b4e21677521@nixpkgs.nixlore.dev>
References: <90280@nixpkgs.nixlore.dev> <90280.patch.0b4e21677521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90280#discussion_r449690054
X-GitHub-Login: chkno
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

Why does this test `cfg.efiVars` but then write to `NIX_EFI_VARS`?
