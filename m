From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Mon, 05 Oct 2020 02:57:29 +0000
Message-ID: <97407.c703369867@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-703369867
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK everything seems consistent with [the patchelf issue](https://github.com/NixOS/patchelf/issues/244) having the description of the correct fix, but I think it is possible to workaround the issue for ghc bootstrap by making sure patchelf's change to the section is neutral or shrinking:
> 
> ```
> diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> index 41af279e83f..2e0b5cd678b 100644
> --- a/pkgs/development/compilers/ghc/8.6.5-binary.nix
> +++ b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> @@ -120,10 +120,13 @@ stdenv.mkDerivation rec {
>    # On Linux, use patchelf to modify the executables so that they can
>    # find editline/gmp.
>    postFixup = stdenv.lib.optionalString stdenv.isLinux ''
> +    for p in $(find "$out/lib" -type f -name "*\.so*"); do
> +	(cd $out;ln -s $p `basename $p`)
> +    done
>      for p in $(find "$out" -type f -executable); do
>        if isELF "$p"; then
>          echo "Patchelfing $p"
> -        patchelf --set-rpath "${libPath}:$(patchelf --print-rpath $p)" $p
> +        patchelf --set-rpath "$out:${libPath}" $p
>        fi
>      done
>    '' + stdenv.lib.optionalString stdenv.isDarwin ''
> ```
> 
> On my rock64, this seems to get fix all the executables in ghc-binary (and go on to running out of memory linking cabal, which hopefully just means I need to add swap).
> 
> Probably a workaround like this could be cleaner and would best be limited to aarch64, but might be a good interim option to unblock ghc on aarch64 until a new version of patchelf is ready?

I love workarounds :+1:
