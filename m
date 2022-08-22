From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: expose EFI prefixes and refactor qemu-vm with it
Date: Mon, 22 Aug 2022 15:17:30 +0000
Message-ID: <187887.rc951569949@nixpkgs.nixlore.dev>
In-Reply-To: <187887.patch.c91d0713ac47@nixpkgs.nixlore.dev>
References: <187887@nixpkgs.nixlore.dev> <187887.patch.c91d0713ac47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187887#discussion_r951569949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -98,12 +98,9 @@ let
> [...]
> -    if pkgs.stdenv.hostPlatform.isx86 then "${pkgs.OVMF.fd}/FV/OVMF"
> -    else if pkgs.stdenv.isAarch64 then "${pkgs.OVMF.fd}/FV/AAVMF"
> -    else throw "No EFI firmware available for platform";
> -  efiFirmware = "${efiPrefix}_CODE.fd";
> -  efiVarsDefault = "${efiPrefix}_VARS.fd";
> +  efiPrefix = pkgs.OVMF.getEfiPrefix pkgs.stdenv.hostPlatform;
> +  efiFirmware = efiPrefix.firmware;
> +  efiVarsDefault = efiPrefix.variables;

We might as well inline efiFirmware and efiVarsDefault to reduce the layers of redirection.
