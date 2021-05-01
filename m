From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 19:57:07 +0000
Message-ID: <121391.rc624557408@nixpkgs.nixlore.dev>
In-Reply-To: <121391.rc624554099@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev> <121391.rc624554099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#discussion_r624557408
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/cabal2nix-latest.nix b/pkgs/development/haskell-modules/cabal2nix-latest.nix
> @@ -0,0 +1,40 @@
> [...]
> +  preCheck = ''
> +    export PATH="$PWD/dist/build/cabal2nix:$PATH"
> +    export HOME="$TMPDIR/home"
> +  '';
> +  homepage = "https://github.com/nixos/cabal2nix#readme";
> +  description = "Convert Cabal files into Nix build instructions";
> +  license = lib.licenses.bsd3;
> +}

Okay, well. Now that I learned that I can use `nix-shell maintainers/scripts/update.nix --argstr package haskellPackages.cabal2nix-latest` I wonder if it’s a smart id to have the update script at such a prominent position as `maintainers/scripts/haskell`.
