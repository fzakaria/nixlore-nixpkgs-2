From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: extract GRUB EFI boot logic and offer systemd-boot as an alternative
Date: Tue, 01 Aug 2023 21:17:50 +0000
Message-ID: <246441.rc1281165314@nixpkgs.nixlore.dev>
In-Reply-To: <246441.patch.e395a6d3350c@nixpkgs.nixlore.dev>
References: <246441@nixpkgs.nixlore.dev> <246441.patch.e395a6d3350c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246441#discussion_r1281165314
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/systemd-boot-efi-image.nix b/nixos/modules/installer/cd-dvd/systemd-boot-efi-image.nix
> @@ -0,0 +1,153 @@
> [...]
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  efiArch = pkgs.stdenv.hostPlatform.efiArch;
> +
> +  mkLoaderEntry = { title, version, linux ? null, initrd ? null, options ? null }@attrs:

This would be a lovely addition to pkgs/build-support/trivial-builders/
