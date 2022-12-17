From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Sat, 17 Dec 2022 18:57:10 +0000
Message-ID: <204840.rc1051442969@nixpkgs.nixlore.dev>
In-Reply-To: <204840.rc1051424873@nixpkgs.nixlore.dev>
References: <204840@nixpkgs.nixlore.dev> <204840.rc1051424873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840#discussion_r1051442969
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -772,6 +772,23 @@ rec {
> [...]
> +  /* Evaluates to `value`, type-checking it lazily against `type`, and raising an
> +     error if the type doesn't match.
> +  */
> +  typeChecking = { type, value, pos ? builtins.unsafeGetAttrPos "value" args, loc ? [ "value" ] }@args: let
> +    merged = mergeDefinitions loc type [
> +      { file = pos.file or unknownModule; inherit value; }
> +    ];
> +  in merged.mergedValue;

So you're suggesting something like `checkOutput = v: isList v && all elemType.checkOutput v`, for `listOf elemType`? That seems like a lot of code duplication, but I guess we could at least make `checkOutput` default to `check` if not given.

In any case I'll probably just move the functions out of `lib` for this PR.
