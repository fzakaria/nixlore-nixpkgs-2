From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bring back `types.functionTo`
Date: Mon, 25 Jan 2021 23:01:03 +0000
Message-ID: <110707.rc564101844@nixpkgs.nixlore.dev>
In-Reply-To: <110707.patch.e9101d4a3bc9@nixpkgs.nixlore.dev>
References: <110707@nixpkgs.nixlore.dev> <110707.patch.e9101d4a3bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110707#discussion_r564101844
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -453,6 +453,16 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = elemType; };
>      };
>  
> +    functionTo = elemType: mkOptionType {
> +      name = "function that evaluates to a(n) ${elemType.name}";
> +      check = isFunction;
> +      merge = loc: defs:
> +        fnArgs: elemType.merge loc (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs);

Do we have test cases for preserving definition locations in error messages?
