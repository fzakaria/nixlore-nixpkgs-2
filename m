From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 13 Nov 2023 20:27:34 +0000
Message-ID: <257525.rc1391666341@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.3aa4ed098504@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.3aa4ed098504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1391666341
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -30,7 +31,10 @@ let
>          # To ensure that we can rebuild the grub configuration on the nixos-rebuild
>          system.extraDependencies = with pkgs; [ stdenvNoCC ];
>  
> -        ${optionalString systemdStage1 "boot.initrd.systemd.enable = true;"}
> +        ${optionalString systemdStage1 "boot.initrd.systemd = {
> +          enable = true;
> +          ${optionalString clevisTest "network.enable = true;"}

Why use `boot.initrd.systemd.network.enable` and not `boot.initrd.network.enable`? It should work for both systemd initrd and scripted initrd to just use `boot.initrd.network.enable`. The `boot.initrd.systemd.network.enable` option is for people who want `networkd` but don't want the default configuration things that nixos would set up. You've already got the other one below for scripted initrd; might as well remove this and make that unconditional.
