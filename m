From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rest-rewrite: fix tests
Date: Wed, 28 Jun 2023 03:37:39 +0000
Message-ID: <240235.rc1244625262@nixpkgs.nixlore.dev>
In-Reply-To: <240235.patch.8e83e7f62e2a@nixpkgs.nixlore.dev>
References: <240235@nixpkgs.nixlore.dev> <240235.patch.8e83e7f62e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240235#discussion_r1244625262
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -720,6 +720,17 @@ self: super: builtins.intersectAttrs super {
> [...]
> +    testToolDepends = (drv.testToolDepends or [ ]) ++ [ pkgs.graphviz pkgs.z3 ];
> +
> +    # Test suite 'rest' relies on the relative dir graphs/ existing. This
> +    # is a problem for "out of tree" builds, as the directory is not copied
> +    # over.
> +    postPatch = ''
> +      mkdir graphs
> +    '';

Could you report this upstream, and add a link to the issue here in this comment?

If this directory is necessary for the tests, then it either needs to be in the .cabal file, or explicitly created by the test suite.  Otherwise, building from the sdist won't work (like in the case of trying to do a build from `stack unpack`).
