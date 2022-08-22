From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: expose EFI prefixes and refactor qemu-vm with it
Date: Mon, 22 Aug 2022 21:58:27 +0000
Message-ID: <187887.rc951949402@nixpkgs.nixlore.dev>
In-Reply-To: <187887.patch.c91d0713ac47@nixpkgs.nixlore.dev>
References: <187887@nixpkgs.nixlore.dev> <187887.patch.c91d0713ac47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187887#discussion_r951949402
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -98,12 +98,10 @@ let
> [...]
>  
> -  efiPrefix =
> -    if pkgs.stdenv.hostPlatform.isx86 then "${pkgs.OVMF.fd}/FV/OVMF"
> -    else if pkgs.stdenv.isAarch64 then "${pkgs.OVMF.fd}/FV/AAVMF"
> -    else throw "No EFI firmware available for platform";
> -  efiFirmware = "${efiPrefix}_CODE.fd";
> -  efiVarsDefault = "${efiPrefix}_VARS.fd";
> +  # TODO: support alternatives to OVMF implementations

Do you plan to implement this?

You could add two options to represent the paths.

I don't think the TODO carries useful info.

```suggestion
```
