From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system/boot/initrd-network: Add explicit enable option for UDHCPC
Date: Fri, 26 Nov 2021 20:07:34 +0000
Message-ID: <147088.rc757681176@nixpkgs.nixlore.dev>
In-Reply-To: <147088.patch.d4f17491a3ef@nixpkgs.nixlore.dev>
References: <147088@nixpkgs.nixlore.dev> <147088.patch.d4f17491a3ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147088#discussion_r757681176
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

```suggestion
      default = config.networking.useDHCP || dhcpInterfaces != [];
      defaultText = literalExpression ''config.networking.useDHCP || dhcpInterfaces != []'';
```
otherwise this default will show up as a literal in the manual
