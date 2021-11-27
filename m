From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system/boot/initrd-network: Add explicit enable option for UDHCPC
Date: Sat, 27 Nov 2021 15:25:47 +0000
Message-ID: <147088.rc757791633@nixpkgs.nixlore.dev>
In-Reply-To: <147088.rc757681176@nixpkgs.nixlore.dev>
References: <147088@nixpkgs.nixlore.dev> <147088.rc757681176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147088#discussion_r757791633
X-GitHub-Login: pennae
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

in the context of the description we think that `dhcpInterfaces` makes sufficient sense here. and while the default *is* correct for an entirely unconfigured nixos, it does give the impression that the default is the *literal* `true`, which is somewhat misleading. it'd be good for options that default to expressions depending on the configuration to somehow communicate that they do, instead of just using their unconfigured value for the manual.

(also we're trying to make the option doc build a lot faster, and doing so requires that options with non-literal defaults have a literal defaultText.)
