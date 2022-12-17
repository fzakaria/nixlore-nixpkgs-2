From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Sat, 17 Dec 2022 16:21:03 +0000
Message-ID: <204840.rc1051424873@nixpkgs.nixlore.dev>
In-Reply-To: <204840.r1221824341@nixpkgs.nixlore.dev>
References: <204840@nixpkgs.nixlore.dev> <204840.r1221824341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840#discussion_r1051424873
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

The names of types describe the output type, and it would be reasonable to expect this to check what the name of the type suggests.
However, as you know, this checks module system definition inputs, and not type outputs. This is not an acceptable implementation; at least not for `lib`.
If you don't want to implement an output checking method on the types, you may choose to move these functions to check-meta, with an explanatory comment.
