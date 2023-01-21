From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.39 -> 2.40
Date: Sat, 21 Jan 2023 12:34:34 +0000
Message-ID: <211126.rc1083284878@nixpkgs.nixlore.dev>
In-Reply-To: <211126.rc1083251541@nixpkgs.nixlore.dev>
References: <211126@nixpkgs.nixlore.dev> <211126.rc1083251541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211126#discussion_r1083284878
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
> @@ -5,6 +5,7 @@
>  , cmake
>  , python3
>  , libffi
> +, enableGoldPlugin ? (!stdenv.isDarwin && !stdenv.targetPlatform.isWasi)

I expected the change to trigger firefox (and llvm targeting wasm) to rebuild:

```
  ] ++ optionals (enableGoldPlugin) [
    "-DLLVM_BINUTILS_INCDIR=${libbfd.dev}/include"
```

It's not too much of a rebuld, but I'd still like to have it here if it's not too much of a complexity for the whole PR.
