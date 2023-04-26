From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make it possible to use UEFI without bootloaders
Date: Wed, 26 Apr 2023 22:43:21 +0000
Message-ID: <228347.rc1178463196@nixpkgs.nixlore.dev>
In-Reply-To: <228347.rc1178400843@nixpkgs.nixlore.dev>
References: <228347@nixpkgs.nixlore.dev> <228347.rc1178400843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228347#discussion_r1178463196
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -169,18 +169,21 @@ let
> [...]
> -            cp ${systemImage}/efi-vars.fd "$NIX_EFI_VARS"
> -            chmod 0644 "$NIX_EFI_VARS"
> -          fi
> -        ''}
> +        # VM needs writable EFI vars
> +        if ! test -e "$NIX_EFI_VARS"; then
> +          ${if cfg.useBootLoader then
> +            ''cp ${systemImage}/efi-vars.fd "$NIX_EFI_VARS"''

Ahh right because make-disk-image already manipulates them in `vmTools.runInLinuxVM` and we want the already manipulated ones when we use a disk image in this module. Maybe worth a comment?
