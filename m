From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Use preferred version of iptables
Date: Sat, 10 May 2025 06:53:30 +0000
Message-ID: <228625.rc2082979441@nixpkgs.nixlore.dev>
In-Reply-To: <228625.patch.13bb8528690a@nixpkgs.nixlore.dev>
References: <228625@nixpkgs.nixlore.dev> <228625.patch.13bb8528690a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228625#discussion_r2082979441
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -410,11 +410,11 @@ in
> [...]
>          libressl.nc
> -        iptables
> +        config.networking.firewall.package
>          cfg.package
>          cfg.qemu.package
>        ];
> -      etc.ethertypes.source = "${pkgs.iptables}/etc/ethertypes";
> +      etc.ethertypes.source = "${config.networking.firewall.package}/etc/ethertypes";

The default value for firewall.package is `if config.networking.nftables.enable then "pkgs.nftables" else "pkgs.iptables"`.

`nftables` doesn't contain `/etc/ethertypes` so this wouldn't work when using nftables, right?
