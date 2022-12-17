From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Sat, 17 Dec 2022 16:46:45 +0000
Message-ID: <204840.rc1051427236@nixpkgs.nixlore.dev>
In-Reply-To: <204840.rc1051424873@nixpkgs.nixlore.dev>
References: <204840@nixpkgs.nixlore.dev> <204840.rc1051424873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840#discussion_r1051427236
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

I'm not entirely sure what you mean by type inputs and outputs. Is this about my earlier comment about `mkIf`? I don't really see a solution to that that doesn't involve a deep refactoring of the module system.
