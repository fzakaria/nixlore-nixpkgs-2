From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Tue, 02 Nov 2021 17:14:05 +0000
Message-ID: <144013.rc741306030@nixpkgs.nixlore.dev>
In-Reply-To: <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r741306030
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,167 @@
> [...]
> +      #qmdump#map:virtio0:drive-virtio0:local-lvm:raw:
> +    '';
> +  in {
> +    system.build.VMA = import ../../lib/make-disk-image.nix {
> +      name = "proxmox-${cfg.filenameSuffix}";
> +      postVM = let
> +        # Build qemu with PVE's patch that adds support for the VMA format
> +        vma = pkgs.qemu.overrideAttrs ( super: {

You probably don't care about support for all architectures (which take time to build), so you can override `qemu_kvm` instead of `qemu`.
