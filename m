From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Fri, 09 Jul 2021 14:49:07 +0000
Message-ID: <129289.rc667007181@nixpkgs.nixlore.dev>
In-Reply-To: <129289.rc664127023@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev> <129289.rc664127023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#discussion_r667007181
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -361,7 +365,11 @@ stdenv.mkDerivation rec {
>      homepage = "http://haskell.org/ghc";
>      description = "The Glasgow Haskell Compiler";
>      license = lib.licenses.bsd3;
> -    platforms = ["x86_64-linux" "armv7l-linux" "aarch64-linux" "i686-linux" "x86_64-darwin"];
> +    # HACK: since we can't encode the libc / abi in platforms, we need
> +    # to make the platform list dependent on the evaluation platform
> +    # in order to avoid eval errors with musl which supports less
> +    # platforms than the default libcs (i. e. glibc / libSystem)

```suggestion
    # platforms than the default libcs (i. e. glibc / libSystem).
    # This is done for the benefit of Hydra, so `packagePlatforms`
    # won't return any platforms that would cause an evaluation
    # failure for `pkgsMusl.haskell.compiler.ghc8102Binary`, as
    # long as the evaluator runs on a platform that supports
    # `pkgsMusl`.
```
