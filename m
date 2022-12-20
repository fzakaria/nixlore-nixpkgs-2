From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 20 Dec 2022 08:50:01 +0000
Message-ID: <203641.rc1053053443@nixpkgs.nixlore.dev>
In-Reply-To: <203641.patch.2900974e7604@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.patch.2900974e7604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1053053443
X-GitHub-Login: Mic92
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

This also should not be in a commit that changes documentation but in your secureboot test commit.
