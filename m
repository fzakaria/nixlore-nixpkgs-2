From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Sat, 17 Dec 2022 19:27:40 +0000
Message-ID: <204840.rc1051446381@nixpkgs.nixlore.dev>
In-Reply-To: <204840.rc1051424873@nixpkgs.nixlore.dev>
References: <204840@nixpkgs.nixlore.dev> <204840.rc1051424873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840#discussion_r1051446381
X-GitHub-Login: roberth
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

I guess you could call that duplication, yes. They're similar code paths to achieve similar goals, but there's no opportunity for code reuse a the type interface level, and any reuse achieved by a `mkOptionType` helper function would be disproportionally slow, considering how widely this code is going to be called.
So yeah, the implementation is not pretty, but what matters most is how it behaves, and the interface towards users of types and the module system.



> In any case I'll probably just move the functions out of `lib` for this PR.

sgtm



> something like `checkOutput = v: isList v && all elemType.checkOutput v`,

Maybe. This does not allow lazy checking, or nice error messages that can be listed, like the assertions and warnings in NixOS. Can be discussed later.
