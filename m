From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memorymapping: constrain to darwin (fails on linux)
Date: Sat, 18 Sep 2021 17:58:45 +0000
Message-ID: <138404.rc711621382@nixpkgs.nixlore.dev>
In-Reply-To: <138404.rc711605224@nixpkgs.nixlore.dev>
References: <138404@nixpkgs.nixlore.dev> <138404.rc711605224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138404#discussion_r711621382
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/memorymapping/default.nix b/pkgs/development/libraries/memorymapping/default.nix
> @@ -37,7 +37,9 @@ stdenv.mkDerivation {
>      description = "fmemopen for Mac OS and iOS";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ veprbl ];
> -    platforms = platforms.unix;
> +    # Uses BSD-style funopen() to implement glibc-style fmemopen().
> +    # Add more BSDs if you need to.
> +    platforms = platforms.darwin;
>      broken = stdenv.isAarch64;

I suspect `isGNU` is really about `gcc/clang` compiler and not libc (it outgh to be named isGCC):

```
nix-repl> clangStdenv.cc.isGNU
false

nix-repl> stdenv.cc.isGNU
true

nix-repl> stdenv.hostPlatform.libc
"glibc"

nix-repl> clangStdenv.hostPlatform.libc
"glibc"
```

I guess what wee need is `clangStdenv.hostPlatform.libc NOT IN ("glibc", "musl")` or `clangStdenv.hostPlatform.libc IN (${BSD_VARIANTS})`.
