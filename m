From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib`: Working with nested attrsets of packages
Date: Fri, 09 Jun 2023 21:13:14 +0000
Message-ID: <202517.rc1224782986@nixpkgs.nixlore.dev>
In-Reply-To: <202517.patch.8ef829ffb379@nixpkgs.nixlore.dev>
References: <202517@nixpkgs.nixlore.dev> <202517.patch.8ef829ffb379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202517#discussion_r1224782986
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -98,4 +106,71 @@ in
> [...]
> +          then { ${k} = mapAttrs (k: lib.getDerivationsChildStrict) (filterAttrs (k: isAttrs) v); }
> +          else { }
> +        )
> +        v0;
> +
> +  /*
> +    `joinDerivationsLeafStrictSep <sep> <v>` turns the tree of derivations `<v>`
> +    into an attribute set of derivations.

```suggestion
    `joinDerivationsLeafStrictSep <sep> <v>` deletes all non-derivation leaves from the nested attrset `<v>` and flattens the result.
```
