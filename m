From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Sat, 25 Mar 2023 15:51:34 +0000
Message-ID: <223064.rc1148393832@nixpkgs.nixlore.dev>
In-Reply-To: <223064.rc1148391416@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev> <223064.rc1148391416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#discussion_r1148393832
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -466,7 +466,11 @@ rec {
> [...]
>        check = x: isDerivation x || isStorePath x;
>        merge = loc: defs:
> -        let res = mergeOneOption loc defs;
> +        # See https://github.com/NixOS/nixpkgs/issues/222753 for design details.
> +        # Reconcile packages using `outPath` equality
> +        # `meta` attribute is ignored as it is not supposed
> +        # to have any role in the actual contents of the derivation.
> +        let res = mergeEqualOption loc (map (def: def.outPath) defs);

is `toDerivation` no-op on existing derivations or stuff that possess `outPath` or should I actively filter and map only those who need to be transformed?
