From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 20 Dec 2022 21:18:10 +0000
Message-ID: <203641.rc1053760689@nixpkgs.nixlore.dev>
In-Reply-To: <203641.rc1053053443@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.rc1053053443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1053760689
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/secureboot.nix b/nixos/tests/secureboot.nix
> @@ -16,7 +16,7 @@ let
>      };
>      boot.loader.systemd-boot.enable = true;
>      boot.loader.efi.canTouchEfiVariables = true;
> -    environment.systemPackages = [ pkgs.efibootmgr pkgs.sbsigntool pkgs.sbctl ];
> +    environment.systemPackages = with pkgs; [ efibootmgr sbsigntool sbctl ];

True
