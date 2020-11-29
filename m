From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.hevm: unbreak
Date: Sun, 29 Nov 2020 02:32:05 +0000
Message-ID: <105298.rc532132788@nixpkgs.nixlore.dev>
In-Reply-To: <105298.r540429927@nixpkgs.nixlore.dev>
References: <105298@nixpkgs.nixlore.dev> <105298.r540429927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105298#discussion_r532132788
X-GitHub-Login: cdepillabout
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

This `addExtraLibrary` shouldn't be here.

The problem here is that `cabal2nix` doesn't know about this `libff` library.

What you need to do is send a PR to `master` adding `libff`, and then a separate PR to https://github.com/NixOS/cabal2nix creating this `ff` to `libff` mapping.  Please feel free to ping me on both PRs.

Here is the function you have to add to:

https://github.com/NixOS/cabal2nix/blob/d19490223d91a2db1708e423eb205884e9a9d558/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs#L16-L27

Once both of these are merged in, you can finally send a PR adding `dontCheck` and `doJailbreak` for `hevm`.  (Although keep in mind that if you send a PR adding `doJailbreak` for `hevm`, we'll ask you to send a PR / create an issue upstream reporting that they need to loosen their version bounds, so you might want to do that in advance.)
