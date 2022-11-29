From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nftables: add option to not drop the whole ruleset
Date: Tue, 29 Nov 2022 15:07:26 +0000
Message-ID: <203606.rc1034878998@nixpkgs.nixlore.dev>
In-Reply-To: <203606.patch.76f62205161c@nixpkgs.nixlore.dev>
References: <203606@nixpkgs.nixlore.dev> <203606.patch.76f62205161c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203606#discussion_r1034878998
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -82,18 +82,27 @@ in
> [...]
>            can be loaded using "nft -f".  The ruleset is updated atomically.
>          '';
>      };
> +    networking.nftables.stopRuleset = mkOption {
> +      type = types.lines;
> +      default = "flush ruleset";
> +      example = ''
> +        table inet nixos_fw

For reasons which I sadly don't remember, I decided not to do it like this in my downstream firewall module, but instead check in a shell script if these tables exist and only run `delete`.

Maybe… there was/is an issue with having a table definition twice in the same `nft -f` script?

Could you maybe add a simple nixos test for this or add it to an existing one?
