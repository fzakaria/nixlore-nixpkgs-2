From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Wed, 03 Nov 2021 06:42:12 +0000
Message-ID: <144013.rc741650279@nixpkgs.nixlore.dev>
In-Reply-To: <144013.rc741638441@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.rc741638441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r741650279
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,165 @@
> [...]
> +  in {
> +    system.build.VMA = import ../../lib/make-disk-image.nix {
> +      name = "proxmox-${cfg.filenameSuffix}";
> +      postVM = let
> +        # Build qemu with PVE's patch that adds support for the VMA format
> +        vma = pkgs.qemu_kvm.overrideAttrs ( super: {
> +          patches = let
> +            rev = "cc707c362ea5c8d832aac270d1ffa7ac66a8908f";

The VMA patch is only required for this one usecase. If we did this, any breaking bugs in PVE's patch would break qemu on nixos.
