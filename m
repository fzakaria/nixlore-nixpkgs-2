From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system/boot/initrd-network: Add explicit enable option for UDHCPC
Date: Sun, 05 Dec 2021 08:29:20 +0000
Message-ID: <147088.rc762527941@nixpkgs.nixlore.dev>
In-Reply-To: <147088.rc757681176@nixpkgs.nixlore.dev>
References: <147088@nixpkgs.nixlore.dev> <147088.rc757681176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147088#discussion_r762527941
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
> @@ -76,13 +75,26 @@ in
>        '';
>      };
>  
> +    boot.initrd.network.udhcpc.enable = mkOption {
> +      type = types.bool;
> +      default = config.networking.useDHCP || dhcpInterfaces != [];

> (also we're trying to make the option doc build a lot faster, and doing so requires that options with non-literal defaults have a literal defaultText.)

Ah, OK.
