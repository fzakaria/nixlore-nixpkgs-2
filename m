From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.hevm: unbreak
Date: Sun, 29 Nov 2020 22:21:51 +0000
Message-ID: <105298.rc532277456@nixpkgs.nixlore.dev>
In-Reply-To: <105298.rc532132788@nixpkgs.nixlore.dev>
References: <105298@nixpkgs.nixlore.dev> <105298.rc532132788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105298#discussion_r532277456
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -830,4 +830,8 @@ self: super: builtins.intersectAttrs super {
>        export HOME=$TMPDIR
>      '';
>    });
> +
> +  # tests depend on a specific version of solc,
> +  # original derivation expects libff to be under ff attribute, add libff explicitly
> +  hevm = dontCheck (doJailbreak (addExtraLibrary super.hevm pkgs.libff));

@cdepillabout here is the libff PR https://github.com/NixOS/nixpkgs/pull/105400 and cabal2nix PR https://github.com/NixOS/cabal2nix/pull/471
