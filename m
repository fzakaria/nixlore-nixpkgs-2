From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.types, formats: Introduce a new `secret` type and use it for generalized secret replacements in `pkgs.formats`
Date: Fri, 01 Jul 2022 19:00:18 +0000
Message-ID: <179471.rc912195141@nixpkgs.nixlore.dev>
In-Reply-To: <179471.patch.bfb95229728f@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev> <179471.patch.bfb95229728f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471#discussion_r912195141
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -58,9 +59,121 @@ rec {
> [...]
> +                lib.nameValuePair prefix item._secret
> +              else if builtins.isAttrs item then
> +                lib.mapAttrsToList (name: value: recurse (prefix + "." + name) value) item
> +              else if builtins.isList item then
> +                lib.imap0 (index: item: recurse (prefix + "[${toString index}]") item) item
> +              else
> +                [];
> +          in lib.listToAttrs (lib.flatten (recurse "" item));

Then you also don't need to do the `flatten` here, which imo is a bit ugly since it needs to do a lot of `isList` checks internally
```suggestion
          in lib.listToAttrs (recurse "" item);
```
