From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskell-language-server: Enable tests
Date: Thu, 19 Nov 2020 00:54:51 +0000
Message-ID: <104215.rc526521155@nixpkgs.nixlore.dev>
In-Reply-To: <104215.patch.b6a00a3765cd@nixpkgs.nixlore.dev>
References: <104215@nixpkgs.nixlore.dev> <104215.patch.b6a00a3765cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104215#discussion_r526521155
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -823,5 +823,12 @@ self: super: builtins.intersectAttrs super {
> [...]
>          ln -s $out/bin/haskell-language-server $out/bin/haskell-language-server-${ghc_major_version}
>         '';
> +    testToolDepends = [ self.cabal-install pkgs.git ];
> +    testTarget = "func-test"; # wrapper test accesses internet
> +    preCheck = ''
> +      export PATH=$PATH:$(pwd)/dist/build/haskell-language-server:$(pwd)/dist/build/haskell-language-server-wrapper
> +      mkdir home
> +      export HOME=$(pwd)/home

In nixpkgs you often see `export HOME=$TMPDIR` (but there does seem to be a lot of variation in this).
