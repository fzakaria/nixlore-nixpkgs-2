From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Wed, 07 Dec 2022 17:58:03 +0000
Message-ID: <204840.rc1042519075@nixpkgs.nixlore.dev>
In-Reply-To: <204840@nixpkgs.nixlore.dev>
References: <204840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840#discussion_r1042519075
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -772,6 +772,23 @@ rec {
> [...]
> +  in merged.mergedValue;
> +
> +  /* A simple deep type-checking function that returns a boolean, for use outside
> +     of the module system.
> +     Note that calling `type.check` is not enough: see `mkOptionType`'s documentation.
> +  */
> +  typeCheck = type: value: let
> +    eval = builtins.tryEval (builtins.deepSeq (typeChecking { inherit type value; }) null);

I guess it doesn't add much value, but you could simplify this to `typeChecking args`.

It improves `pos`, but that only shows up in a hypothetical `abort` message, but that should be a `throw` anyway. So the values is only in simplification and uniformity.
