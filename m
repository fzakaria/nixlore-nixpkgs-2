From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxmox-image: qemu 6.2.0 -> 7.0.0 and fix failing build
Date: Mon, 22 Aug 2022 12:24:08 +0000
Message-ID: <187693.rc951373708@nixpkgs.nixlore.dev>
In-Reply-To: <187693.rc951284775@nixpkgs.nixlore.dev>
References: <187693@nixpkgs.nixlore.dev> <187693.rc951284775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187693#discussion_r951373708
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -129,19 +129,12 @@ with lib;
> [...]
> -
>            patches = let
> -            rev = "b37b17c286da3d32945fbee8ee4fd97a418a50db";
> +            rev = "1976ca460796f28447b41e3618e5c1e234035dd5";
>              path = "debian/patches/pve/0026-PVE-Backup-add-vma-backup-format-code.patch";
>              vma-patch = pkgs.fetchpatch {
> -              url = "https://git.proxmox.com/?p=pve-qemu.git;a=blob_plain;h=${rev};f=${path}";
> -              hash = "sha256-siuDWDUnM9Zq0/L2Faww3ELAOUHhVIHu5RAQn6L4Atc=";

I've left the rev and path in the let, because those are the bits that will most often need to be changed. The rest has been inlined.
