From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: default firewallBackend to nftables, remove firewallBackend
Date: Sun, 02 Jul 2023 09:33:10 +0000
Message-ID: <240918.rc1249387923@nixpkgs.nixlore.dev>
In-Reply-To: <240918.patch.9a85d7715274@nixpkgs.nixlore.dev>
References: <240918@nixpkgs.nixlore.dev> <240918.patch.9a85d7715274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240918#discussion_r1249387923
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -233,7 +233,8 @@ in {
>  
>        firewallBackend = mkOption {
>          type = types.enum [ "iptables" "nftables" "none" ];
> -        default = "iptables";
> +        default = if config.networking.nftables.enable then "nftables" else "iptables";
> +        defaultText = ''if config.networking.nftables.enable then "nftables" else "iptables"'';

Please use `literalExpression`
