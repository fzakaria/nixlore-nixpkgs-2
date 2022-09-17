From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 17 Sep 2022 21:40:42 +0000
Message-ID: <191171.rc973631253@nixpkgs.nixlore.dev>
In-Reply-To: <191171.rc973601235@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.rc973601235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r973631253
X-GitHub-Login: piegamesde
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

I initially had `let list = listOf anything;` locally, but it had a different description which I did not like. I decided to add it to `types.nix` to mirror the raw `attrs`, although I agree that we usually want to use neither of these.

But I can move it back to the let binding if you want to, no strong opinions on my side.
