From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nftables: add option to not drop the whole ruleset
Date: Tue, 29 Nov 2022 15:28:00 +0000
Message-ID: <203606.rc1034905843@nixpkgs.nixlore.dev>
In-Reply-To: <203606.rc1034878998@nixpkgs.nixlore.dev>
References: <203606@nixpkgs.nixlore.dev> <203606.rc1034878998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203606#discussion_r1034905843
X-GitHub-Login: duament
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

It should not be an issue according to https://unix.stackexchange.com/questions/537030/nftables-flush-delete-when-changing-or-creating-new-table. Maybe it's because of a too old kernel.

Anyway, I'll add a test.
