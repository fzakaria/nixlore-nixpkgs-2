From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.lazyFunction: init
Date: Fri, 07 Oct 2022 21:48:49 +0000
Message-ID: <194514.rc990518188@nixpkgs.nixlore.dev>
In-Reply-To: <194514.rc990469839@nixpkgs.nixlore.dev>
References: <194514@nixpkgs.nixlore.dev> <194514.rc990469839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194514#discussion_r990518188
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -467,6 +471,41 @@ rec {
> [...]
> +    Make a function lazy in its arguments.
> +
> +    Normally when you call a function like `{ a, b }: { r = foo a b; }`,
> +    the attribute names of the argument must be evaluated before the evaluator
> +    can return a the (partially evaluated) function body (`{ r = ...; }`).
> +
> +    `lazyFunction` uses reflection on the passed in function and it only works
> +    for functions defined with a "set pattern".

I think it's relevant because using reflection breaks the function abstraction, which is a big deal.
I've removed it for now, because I agree describing the consequences is more important.
