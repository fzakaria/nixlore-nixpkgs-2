From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 17 Sep 2022 16:02:05 +0000
Message-ID: <191171.rc973601235@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.0ada9fff8a86@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.0ada9fff8a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r973601235
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -398,6 +410,14 @@ rec {
> [...]
>  
> +    list = mkOptionType {
> +      name = "list";
> +      description = "list";
> +      check = isList;
> +      merge = loc: foldl' (res: def: res ++ def.value) [];
> +      emptyValue = { value = []; };
> +    };

This type is less precise than `listOf t` and does not seem to offer a significant advantage over `listOf raw`. Nonetheless, putting it here will encourage use of this type in other places, where it is not the right tool. Perhaps you could move it into a `let` binding in `metaTypes` where you need it?
