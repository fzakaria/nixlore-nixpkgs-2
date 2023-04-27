From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make it possible to use UEFI without bootloaders
Date: Thu, 27 Apr 2023 07:56:23 +0000
Message-ID: <228347.rc1178764887@nixpkgs.nixlore.dev>
In-Reply-To: <228347.patch.6e8248c8b249@nixpkgs.nixlore.dev>
References: <228347@nixpkgs.nixlore.dev> <228347.patch.6e8248c8b249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228347#discussion_r1178764887
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -169,18 +169,21 @@ let
> [...]
>        mkdir -p "$TMPDIR/xchg"
>  
> -      ${lib.optionalString cfg.useBootLoader
> +      ${lib.optionalString cfg.useEFIBoot
>        ''
> +        # Expose EFI variables, it's useful even when we are not using a bootloader (!).
> +        # We might always be interested in a UEFI environment even if we directboot, hence
> +        # no guard against `useBootLoader`.

```suggestion
        # We might be interested in having EFI variable storage present even if we aren't booting via UEFI, hence
        # no guard against `useBootLoader`.  Examples:
        # - testing PXE boot or other EFI applications
        # - directbooting LinuxBoot, which `kexec()s` into a UEFI environment that can boot e.g. Windows
```
