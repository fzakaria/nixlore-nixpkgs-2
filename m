From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2raya: v2rayA should start after nftables
Date: Wed, 11 Jan 2023 11:47:50 +0000
Message-ID: <205784.rc1066899012@nixpkgs.nixlore.dev>
In-Reply-To: <205784.patch.e78f2115bf0c@nixpkgs.nixlore.dev>
References: <205784@nixpkgs.nixlore.dev> <205784.patch.e78f2115bf0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205784#discussion_r1066899012
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -16,7 +16,12 @@ with lib;
> [...]
>          Description = "v2rayA service";
>          Documentation = "https://github.com/v2rayA/v2rayA/wiki";
> -        After = [ "network.target" "nss-lookup.target" "iptables.service" "ip6tables.service" ];
> +        After = [
> +          "network.target"
> +          "nss-lookup.target"
> +          "iptables.service"
> +          "nftables.service"

Why dose v2raya start after both nftables and iptables? Usually, only one of them is used, and v2raya will never be started if both of them are in after. It is better to use `config.networking.nftables.enable` or something like it to determine which one is used.
