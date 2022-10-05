From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.lazyFunction: init
Date: Wed, 05 Oct 2022 23:18:07 +0000
Message-ID: <194514.rc988426991@nixpkgs.nixlore.dev>
In-Reply-To: <194514.patch.148c0a25e678@nixpkgs.nixlore.dev>
References: <194514@nixpkgs.nixlore.dev> <194514.patch.148c0a25e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194514#discussion_r988426991
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -467,6 +471,29 @@ rec {
>      then v
>      else k: v;
>  
> +  /*
> +    Make an function with a "set pattern" delay its evaluation of the attribute
> +    set in the argument.

I can neither parse nor understand this sentence. Took me a while to understand, but here's my suggestion for a better description:

> Turns functions of the form `{ a, b }: f a b` (which evaluates the argument before evaluating the function body) into `args: f args.a args.b` (which evaluates the argument only when one of its attributes is needed). This is especially useful for fixed-point functions, which are only compatible with the latter form.
