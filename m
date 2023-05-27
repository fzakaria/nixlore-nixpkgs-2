From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.3
Date: Sat, 27 May 2023 10:10:11 +0000
Message-ID: <233112.rc1207847220@nixpkgs.nixlore.dev>
In-Reply-To: <233112.patch.40d608b3eb12@nixpkgs.nixlore.dev>
References: <233112@nixpkgs.nixlore.dev> <233112.patch.40d608b3eb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233112#discussion_r1207847220
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glualint/default.nix b/pkgs/development/tools/glualint/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    filepath
> +    optparse-applicative
> +    signal
> +  ];
> +
> +  preBuild = ''
> +    echo "Generating attribute grammar haskell files"
> +    uuagc --haskellsyntax --data src/GLua/AG/AST.ag

It appears that the `cabal sdist` command I'll use to upload glualint will already turn the UUAGC `.ag` files into `.hs` files. 

When `glualint` is uploaded to hackage, I'm hoping that the Nixpkgs hackage script will automatically pick it up and add it to `pkgs/development/haskell-modules/hackage-packages.nix`, making this entire file no longer needed.
