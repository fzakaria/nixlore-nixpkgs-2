From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Wed, 07 Dec 2022 15:39:10 +0000
Message-ID: <204840.rc1042365554@nixpkgs.nixlore.dev>
In-Reply-To: <204840.rc1041371967@nixpkgs.nixlore.dev>
References: <204840@nixpkgs.nixlore.dev> <204840.rc1041371967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840#discussion_r1042365554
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

I don't know.

Maybe it should be something like `typeChecking = { value, pos ? builtins.unsafeGetAttrPos "value" args }@args: .....`?
That keeps it fairly simple and gives a source location fairly reliably.
