From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 12:29:00 +0000
Message-ID: <234651.rc1209270394@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209270394
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -75,19 +75,26 @@ rec {
> [...]
>        result = f origArgs;
> 
> -      # Creates a functor with the same arguments as f
> -      copyArgs = g: lib.setFunctionArgs g (lib.functionArgs f);
> -      # Changes the original arguments with (potentially a function that returns) a set of new attributes
> -      overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs origArgs else newArgs);
> +      # If rattrs is a function, apply it to attrs, or else return rattrs.
> +      applyRattrs = rattrs: attrs: if lib.isFunction rattrs then rattrs attrs else rattrs;

`applyRattrs` is just `lib.toFunction`.

Reusing that is similar to a "float out" refactoring, which has the added benefit of reducing the size of the returned closures.
