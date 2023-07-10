From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fix: Improve doc
Date: Mon, 10 Jul 2023 22:29:18 +0000
Message-ID: <242318.rc1258972914@nixpkgs.nixlore.dev>
In-Reply-To: <242318.rc1258578610@nixpkgs.nixlore.dev>
References: <242318@nixpkgs.nixlore.dev> <242318.rc1258578610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242318#discussion_r1258972914
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -1,26 +1,66 @@
> [...]
>    /*
> -    Compute the fixed point of the given function `f`, which is usually an
> -    attribute set that expects its final, non-recursive representation as an
> -    argument:
> +    `fix f` computes the fixed point of the given function `f`. In other words, the return value is `x` in `x = f x`.
>  
> +    `f` is usually returns an attribute set that expects its final, non-recursive representation as an argument.
> +    `f` must be a lazy function.

I'd rather you don't edit my own comment fwiw! (why does GitHub even allow that though..) I edited it back now.

In particular, the "This can only be meaningful when" part is intentional, it should not be "This is only meaningful when". Because just using e.g. an attribute set in the result doesn't mean you'll get something "meaningful", e.g. `f (attrs: { x = attrs.x + 1; })`. 

The only thing we know here is that if you _don't_ use an attribute set, a list or a function, it's definitely going to either result in an infinite recursion (`f (x: x + 1)`), or in a constant value (`f (x: 1)`), which is definitely not meaningful.
