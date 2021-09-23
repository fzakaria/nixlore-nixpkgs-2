From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] haskellPackages: update stackage and hackage
Date: Thu, 23 Sep 2021 00:16:19 +0000
Message-ID: <138596.rc714395402@nixpkgs.nixlore.dev>
In-Reply-To: <138596.patch.c57ad7ccb90a@nixpkgs.nixlore.dev>
References: <138596@nixpkgs.nixlore.dev> <138596.patch.c57ad7ccb90a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138596#discussion_r714395402
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.1.nix b/pkgs/development/compilers/ghc/9.2.1.nix
> @@ -144,6 +144,14 @@ stdenv.mkDerivation (rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-darwin-link-failure.patch";
> +      url = "https://gitlab.haskell.org/ghc/ghc/-/commit/77456387025ca74299ecc70621cbdb62b1b6ffc9.patch";
> +      sha256 = "1g8smrn7hj8cbp9fhrylvmrb15s0xd8lhdgxqnx0asnd4az82gj8";
> +    })

@sternenseemann Could you write a comment about why this is needed?

I guess it is https://gitlab.haskell.org/ghc/ghc/-/issues/19950#note_373726?
