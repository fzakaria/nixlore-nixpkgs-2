From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8102Binary: fix w/ store path containing "xxx"
Date: Thu, 21 Apr 2022 02:11:43 +0000
Message-ID: <169230.rc854718082@nixpkgs.nixlore.dev>
In-Reply-To: <169230.patch.d331463a2c7e@nixpkgs.nixlore.dev>
References: <169230@nixpkgs.nixlore.dev> <169230.patch.d331463a2c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169230#discussion_r854718082
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -272,6 +272,12 @@ stdenv.mkDerivation rec {
>      lib.optionalString stdenv.isLinux ''
>        find . -type f -executable -exec patchelf \
>            --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
> +    '' +
> +    # The Makefile uses 'xxx' as a temporary placeholder in some path substitution
> +    # machinery which can break the build if the store path / prefix happens to
> +    # contain this string.

```suggestion
    # contain this string.
    # https://gitlab.haskell.org/ghc/ghc/-/issues/21402
```
