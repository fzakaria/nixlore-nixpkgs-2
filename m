From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasura graphql-engine: 1.0.0 -> 2.0.5
Date: Mon, 16 Aug 2021 11:00:50 +0000
Message-ID: <133621.rc689437924@nixpkgs.nixlore.dev>
In-Reply-To: <133621.patch.3b1a6b95d482@nixpkgs.nixlore.dev>
References: <133621@nixpkgs.nixlore.dev> <133621.patch.3b1a6b95d482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133621#discussion_r689437924
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -224,6 +224,9 @@ self: super: builtins.intersectAttrs super {
>    # Test suite wants to connect to $DISPLAY.
>    hsqml = dontCheck (addExtraLibraries (super.hsqml.override { qt5 = pkgs.qt5Full; }) [pkgs.libGLU pkgs.libGL]);
>  
> +  # Wants to check against a real DB, Needs freetds
> +  odbc = dontCheck (addBuildDepends super.odbc [ pkgs.freetds ]);

Try using `addExtraLibraries` instead of `addBuildDepends` which would avoid propagating.
