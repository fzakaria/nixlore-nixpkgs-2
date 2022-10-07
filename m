From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.lazyFunction: init
Date: Fri, 07 Oct 2022 20:16:23 +0000
Message-ID: <194514.rc990470969@nixpkgs.nixlore.dev>
In-Reply-To: <194514.patch.148c0a25e678@nixpkgs.nixlore.dev>
References: <194514@nixpkgs.nixlore.dev> <194514.patch.148c0a25e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194514#discussion_r990470969
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -467,6 +471,41 @@ rec {
> [...]
> +    the attribute names of the argument must be evaluated before the evaluator
> +    can return a the (partially evaluated) function body (`{ r = ...; }`).
> +
> +    `lazyFunction` uses reflection on the passed in function and it only works
> +    for functions defined with a "set pattern".
> +
> +    It makes a function like `{ a, b }: { r = foo a b; }` behave like
> +    `args: { r = foo args.a args.b; }`.

```suggestion
    In other words, it makes a function like `{ a, b }: { r = foo a b; }` behave like
    `args: { r = foo args.a args.b; }` instead.
```
