From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make it possible to use UEFI without bootloaders
Date: Wed, 26 Apr 2023 22:51:56 +0000
Message-ID: <228347.rc1178467503@nixpkgs.nixlore.dev>
In-Reply-To: <228347.rc1178401125@nixpkgs.nixlore.dev>
References: <228347@nixpkgs.nixlore.dev> <228347.rc1178401125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228347#discussion_r1178467503
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -169,18 +169,21 @@ let
>        # Create a directory for exchanging data with the VM.
>        mkdir -p "$TMPDIR/xchg"
>  
> -      ${lib.optionalString cfg.useBootLoader
> +      ${lib.optionalString cfg.useEFIBoot
>        ''
> +        # Expose EFI variables, it's useful even when we are not using a bootloader (!).
> +        # We might always be interested in a UEFI environment even if we directboot, hence

Yes right, completely missed that. Also just booting efi binaries that you somehow get via iPXE is a good use case for that, but then we're not really `direct booting` anymore, are we?
