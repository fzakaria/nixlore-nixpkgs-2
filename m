From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Mon, 05 Jul 2021 21:08:20 +0000
Message-ID: <129289.rc664127023@nixpkgs.nixlore.dev>
In-Reply-To: <129289.patch.63b1e6e48990@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev> <129289.patch.63b1e6e48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#discussion_r664127023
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

Sorry to bother you about this again, but maybe it would make things clearer if we mention here that we are doing this for the benefit of hydra, so `pkgsMusl.haskell.compiler.ghc8102Binary` can be evaluated properly even with darwin in `supportedSystems`.

(Technically only if hydra is not running on darwin)
