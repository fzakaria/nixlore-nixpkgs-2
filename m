From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 08:54:38 +0000
Message-ID: <209870.rc1130670704@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1130632552@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1130632552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130670704
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -77,9 +77,9 @@ let
> [...]
>          isEfi = bootLoader == "systemd-boot" || (bootLoader == "grub" && grubUseEfi);
>          bios  = if pkgs.stdenv.isAarch64 then "QEMU_EFI.fd" else "OVMF.fd";
> -    in if !isEfi && !pkgs.stdenv.hostPlatform.isx86 then
> -      throw "Non-EFI boot methods are only supported on i686 / x86_64"
> -    else ''
> +    in if !isEfi && !pkgs.stdenv.hostPlatform.isx86 then ''
> +      machine.succeed("true")
> +    '' else ''

This is actually working as intended on the Hydra side, though I wish we had a cleaner separation between _expected_ eval failures and unexpected ones...
