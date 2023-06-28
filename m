From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rest-rewrite: fix tests
Date: Wed, 28 Jun 2023 03:50:50 +0000
Message-ID: <240235.rc1244631804@nixpkgs.nixlore.dev>
In-Reply-To: <240235.patch.8e83e7f62e2a@nixpkgs.nixlore.dev>
References: <240235@nixpkgs.nixlore.dev> <240235.patch.8e83e7f62e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240235#discussion_r1244631804
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -720,6 +720,17 @@ self: super: builtins.intersectAttrs super {
>      '';
>    }) super.sbv;
>  
> +  rest-rewrite = overrideCabal (drv: {
> +    testToolDepends = (drv.testToolDepends or [ ]) ++ [ pkgs.graphviz pkgs.z3 ];

Would you be able to send a PR to `cabal2nix` adding this?

For example, here:

https://github.com/NixOS/cabal2nix/blob/078350047d358bb450d634d775493aba89b21212/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L73C64-L73C64

In this function you should see some examples of adding new test tools.  You should add a new line for `rest-rewrite`.
