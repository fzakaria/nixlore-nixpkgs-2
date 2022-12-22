From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Thu, 22 Dec 2022 17:14:49 +0000
Message-ID: <203011.rc1055676829@nixpkgs.nixlore.dev>
In-Reply-To: <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1055676829
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -79,30 +77,24 @@ in
> [...]
> -      defaultText = literalMD ''a file with the contents of {option}`networking.nftables.ruleset`'';
> +      type = types.nullOr types.path;
> +      default = null;
>        description =
>          lib.mdDoc ''
>            The ruleset file to be used with nftables.  Should be in a format that
>            can be loaded using "nft -f".  The ruleset is updated atomically.
> +          This option conflicts with ruleset and nftables based firewall.

> and nftables based firewall

Wait what?
