From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabalSdist: Work around cabal#8413
Date: Sun, 21 Aug 2022 11:27:49 +0000
Message-ID: <187726.rc950830000@nixpkgs.nixlore.dev>
In-Reply-To: <187726.patch.ad6f339d6938@nixpkgs.nixlore.dev>
References: <187726@nixpkgs.nixlore.dev> <187726.patch.ad6f339d6938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187726#discussion_r950830000
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -552,7 +552,13 @@ in package-set { inherit pkgs lib callPackage; } self // {
> [...]
>            inherit src;
> -          nativeBuildInputs = [ buildHaskellPackages.cabal-install ];
> +          nativeBuildInputs = [
> +            buildHaskellPackages.cabal-install
> +
> +            # TODO after https://github.com/haskell/cabal/issues/8352
> +            #      remove ghc
> +            buildHaskellPackages.ghc

The `ghc` attribute is a bit like `stdenv`, the package set re-exposes the GHC it uses to build with. The bootstrap set compiler may be of a different version.

```suggestion
            self.ghc
```
