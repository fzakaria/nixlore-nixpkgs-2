From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Tue, 06 Dec 2022 19:28:15 +0000
Message-ID: <204840.rc1041371967@nixpkgs.nixlore.dev>
In-Reply-To: <204840@nixpkgs.nixlore.dev>
References: <204840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840#discussion_r1041371967
X-GitHub-Login: roberth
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

The part before `tryEval` and `deepSeq` could be called `typeChecking`: to return the same value, which is lazily checked on demand. Unlike `fix (a: typeCheck t (f a))`, `typeChecking` would allow `f` to use `a` in parts of its return value.
One alternative naming scheme for these two functions would be `strictCheck` / `lazyCheck`.
