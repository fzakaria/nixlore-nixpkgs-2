From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fix: Improve doc
Date: Mon, 10 Jul 2023 16:38:07 +0000
Message-ID: <242318.rc1258578610@nixpkgs.nixlore.dev>
In-Reply-To: <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
References: <242318@nixpkgs.nixlore.dev> <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242318#discussion_r1258578610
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

```suggestion
    `fix f` computes `x` such that `x = f x`, also known as the fixed point of `f`.
    In other words, it calls `f` with the result of itself.
    This can only be meaningful when `x` is a value that can be partially evaluated, such as an attribute set, a list, or a function.
    This way, `f` can use one part of `x` to compute another part.
```

I'd suggest a wording something like this.

An example with a list and a function would also be good.
