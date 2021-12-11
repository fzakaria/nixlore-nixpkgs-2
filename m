From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Sat, 11 Dec 2021 16:16:38 +0000
Message-ID: <149689.rc767169154@nixpkgs.nixlore.dev>
In-Reply-To: <149689.patch.5cbeddfde486@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.patch.5cbeddfde486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r767169154
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -493,6 +497,31 @@ rec {
>        modules = toList modules;
>      };
>  
> +    # The type of a type!
> +    type = mkOptionType {
> +      name = "type";
> +      description = "type";
> +      check = isAttrs;

This should check at least `_type = "option-type";`

Naming isn't quite consistent: `mkOptionType`/`"option-type"`/`types.type`. "Option type" currently wins, but I do think it's a bit verbose. Renaming `mkOptionType` -> `mkType` would also be ok. Just don't deprecate immediately.
