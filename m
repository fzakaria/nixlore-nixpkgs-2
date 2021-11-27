From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system/boot/initrd-network: Add explicit enable option for UDHCPC
Date: Sat, 27 Nov 2021 05:03:43 +0000
Message-ID: <147088.rc757742339@nixpkgs.nixlore.dev>
In-Reply-To: <147088.rc757681176@nixpkgs.nixlore.dev>
References: <147088@nixpkgs.nixlore.dev> <147088.rc757681176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147088#discussion_r757742339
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

Using the expression doesn't really explain the default, though, I'd need to substitute in the definition of `dhcpInterfaces` for it to be understood, and then it would be quite unwieldy.

The current manual page has my explanation of the default in the description already, and gives the default as it would be on an entirely default NixOS configuration, which seems fine:
![Screenshot of entry in manual page](https://0x0.st/-7gg.png)
