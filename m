From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: fix broken build, reduce build time
Date: Wed, 07 Sep 2022 08:56:30 +0000
Message-ID: <189957.rc964574234@nixpkgs.nixlore.dev>
In-Reply-To: <189957.patch.e7ec55a72d75@nixpkgs.nixlore.dev>
References: <189957@nixpkgs.nixlore.dev> <189957.patch.e7ec55a72d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189957#discussion_r964574234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -127,8 +127,13 @@ with lib;
>        name = "proxmox-${cfg.filenameSuffix}";
>        postVM = let
>          # Build qemu with PVE's patch that adds support for the VMA format
> -        vma = pkgs.qemu_kvm.overrideAttrs ( super: rec {
> +        vma = pkgs.qemu_test.overrideAttrs ( super: rec {

I am not sure if it is a good idea to use the qemu for testing outside of testing
