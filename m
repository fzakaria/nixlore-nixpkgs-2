From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 12:58:25 +0000
Message-ID: <234651.rc1209294167@nixpkgs.nixlore.dev>
In-Reply-To: <234651.r1449421826@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.r1449421826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209294167
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -448,6 +448,11 @@ rec {
>    isFunction = f: builtins.isFunction f ||
>      (f ? __functor && isFunction (f.__functor f));
>  
> +  /* Copy the function arguments (__functionArgs) of the first function
> +     onto the second function.
> +   */
> +  copyFunctionArgs = f: (lib.flip setFunctionArgs) (functionArgs f);

This would benefit from inlining the `flip` call. It's hardly more readable, but does have a significant performance cost, considering that this will be invoked many times.

Stuff like this isn't optimized away like in Haskell.
