From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Wed, 07 Dec 2022 15:00:11 +0000
Message-ID: <204840.rc1042314198@nixpkgs.nixlore.dev>
In-Reply-To: <204840.rc1041371967@nixpkgs.nixlore.dev>
References: <204840@nixpkgs.nixlore.dev> <204840.rc1041371967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840#discussion_r1042314198
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -772,6 +772,17 @@ rec {
> [...]
> +     Note that calling `type.check` is not enough: see `mkOptionType`'s documentation.
> +  */
> +  typeCheck = type: value: let
> +    merged = mergeDefinitions [ ] type [
> +      { file = unknownModule; inherit value; }
> +    ];
> +    eval = builtins.tryEval (builtins.deepSeq merged.mergedValue null);
> +  in eval.success;

Sounds good, I was thinking of adding something like that for situations where we want an error message rather than `false`. The only question is whether `typeChecking` should take a file argument or use `unknownModule` and/or a `loc` argument, since those are used in the error message.
