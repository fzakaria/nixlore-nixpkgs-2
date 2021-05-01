From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 19:28:48 +0000
Message-ID: <121391.rc624554099@nixpkgs.nixlore.dev>
In-Reply-To: <121391.patch.f3f84855e8fa@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev> <121391.patch.f3f84855e8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#discussion_r624554099
X-GitHub-Login: sternenseemann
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

Adding the update script here as well would be nice, but should probably be added via an override in `non-hackage-packages.nix` to avoid a terrible sed hack.
