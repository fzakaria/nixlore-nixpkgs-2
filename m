From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make it possible to use UEFI without bootloaders
Date: Thu, 27 Apr 2023 07:43:38 +0000
Message-ID: <228347.rc1178751426@nixpkgs.nixlore.dev>
In-Reply-To: <228347.rc1178401125@nixpkgs.nixlore.dev>
References: <228347@nixpkgs.nixlore.dev> <228347.rc1178401125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228347#discussion_r1178751426
X-GitHub-Login: ghost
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

> It would be cool if you could add an example of why this is actually useful.

This is a real stretch, but: you might want test a `kexec`-based bootloader booting a final kernel which expects EFI variables.  Linuxboot [can load Windows this way](https://www.phoronix.com/news/LinuxBoot-Can-Boot-Windows).  In this situation you want the VM to have an EFI nvram/pflash device even if the [directbooted](https://qemu-project.gitlab.io/qemu/system/linuxboot.html) first kernel ignores it.
