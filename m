From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.lazyFunction: init
Date: Fri, 07 Oct 2022 20:12:08 +0000
Message-ID: <194514.rc990468156@nixpkgs.nixlore.dev>
In-Reply-To: <194514.patch.148c0a25e678@nixpkgs.nixlore.dev>
References: <194514@nixpkgs.nixlore.dev> <194514.patch.148c0a25e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194514#discussion_r990468156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -467,6 +471,41 @@ rec {
> [...]
>  
> +  /*
> +    Make a function lazy in its arguments.
> +
> +    Normally when you call a function like `{ a, b }: { r = foo a b; }`,
> +    the attribute names of the argument must be evaluated before the evaluator
> +    can return a the (partially evaluated) function body (`{ r = ...; }`).
> +

```suggestion
    can return a the (partially evaluated) function body (`{ r = ...; }`).
    `lazyFunction` can change such a function to not evaluate the attribute
    names of the argument before the body is returned.

```
