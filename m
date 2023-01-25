From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-resolved: add mdns support option
Date: Wed, 25 Jan 2023 01:40:29 +0000
Message-ID: <211169.rc1086123384@nixpkgs.nixlore.dev>
In-Reply-To: <211169.rc1074035882@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev> <211169.rc1074035882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169#discussion_r1086123384
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -48,6 +48,20 @@ in
>        '';
>      };
>  
> +    services.resolved.mdns = mkOption {
> +      default = "true";
> +      example = "false";

Thanks for figuring out the current default, I'll change the default value accordingly then.
With regards to the network specific settings, I could also try to add something for those.
Networkd seems to only require adding the field name to those allowed for the network section https://github.com/NixOS/nixpkgs/blob/3d705240031668a009a6944385d2ae21d24d16d6/nixos/modules/system/boot/networkd.nix#L14-L26
For NetworkManager there seems to be no precendent for connection specific settings exposed in nix, only an option for including text in the config file in the `[connection]` section. Adding an "enable mDNS for all connections by default" type setting should be pretty easy though. https://github.com/NixOS/nixpkgs/blob/3d705240031668a009a6944385d2ae21d24d16d6/nixos/modules/services/networking/networkmanager.nix#L153-L170
