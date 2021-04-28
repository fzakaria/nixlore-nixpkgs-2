From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2 and python3: build unoptimized bytecode again
Date: Wed, 28 Apr 2021 17:37:55 +0000
Message-ID: <120858.rc622400175@nixpkgs.nixlore.dev>
In-Reply-To: <120858.patch.054d7d75a4d7@nixpkgs.nixlore.dev>
References: <120858@nixpkgs.nixlore.dev> <120858.patch.054d7d75a4d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120858#discussion_r622400175
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -296,8 +298,10 @@ in with passthru; stdenv.mkDerivation ({
>          # First we delete all old bytecode.
>          find $out -name "*.pyc" -delete
>          '' + optionalString rebuildBytecode ''
> -        # Then, we build for the two optimization levels.
> -        # We do not build unoptimized bytecode, because its not entirely deterministic yet.
> +        # We build 3 levels of optimized bytecode. Note the default level, without optimizations,
> +        # is not reproducible yet. https://bugs.python.org/issue29708
> +        # Not creating bytecode will result in a large performance loss however, so we do build it.

Reading https://bugs.python.org/issue29708, it sounds like it is "just" that the pyc bytecode includes the py's mtime.

How about adding a:
```
find $out -name '*.py' -exec touch --date=@0 {} +
```
