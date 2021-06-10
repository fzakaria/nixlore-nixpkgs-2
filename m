From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nvfetcher: move overrideCabal to configuration-nix.nix
Date: Thu, 10 Jun 2021 01:11:45 +0000
Message-ID: <126362.rc648781597@nixpkgs.nixlore.dev>
In-Reply-To: <126362.rc648606359@nixpkgs.nixlore.dev>
References: <126362@nixpkgs.nixlore.dev> <126362.rc648606359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126362#discussion_r648781597
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1402,6 +1402,17 @@ self: super: {
> [...]
>  
> +  # Runtime dependencies and CLI completion
> +  nvfetcher = generateOptparseApplicativeCompletion "nvfetcher" (overrideCabal
> +    super.nvfetcher (drv: {
> +      buildTools = drv.buildTools or [ ] ++ [ pkgs.makeWrapper ];
> +      postInstall = drv.postInstall or "" + ''
> +        wrapProgram "$out/bin/nvfetcher" --prefix 'PATH' ':' "${
> +          pkgs.lib.makeBinPath [ pkgs.nvchecker pkgs.nix-prefetch-git ]

Ah, I was confused by this as well.

@sternenseemann Note that it is `nvchecker`, not `nvfetcher`.
