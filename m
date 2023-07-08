From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fix: Improve doc
Date: Sat, 08 Jul 2023 20:30:06 +0000
Message-ID: <242318.rc1257351082@nixpkgs.nixlore.dev>
In-Reply-To: <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
References: <242318@nixpkgs.nixlore.dev> <242318.patch.b82c1c7b5c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242318#discussion_r1257351082
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -1,26 +1,66 @@
>  { lib, ... }:
>  rec {
>    /*
> -    Compute the fixed point of the given function `f`, which is usually an
> -    attribute set that expects its final, non-recursive representation as an
> -    argument:
> +    `fix f` computes the fixed point of the given function `f`. In other words, the return value is `x` in `x = f x`.

```suggestion
    `fix f` computes the fixed point of the given function `f`.
This is the value that satisfies `f x == x`.
```

"In other words" is the function definition, we already have that and it doesn't help.

What's missing here though is a non-magical explanation of how that value is found and when it works at all and why.

For instance, you can't say `fix (x: 1.0 / x)` although clearly the answer should be 1.

You also can't say `fix ({a,b,...}: {a=1;b=2;c=a+b;})` for reasons unclear to me.
