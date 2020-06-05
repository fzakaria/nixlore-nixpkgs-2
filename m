From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Clean-up for some packages in `haskell-modules/configuration-common.nix`.
Date: Fri, 05 Jun 2020 11:54:20 +0000
Message-ID: <89513.rc435870968@nixpkgs.nixlore.dev>
In-Reply-To: <89513.rc435642022@nixpkgs.nixlore.dev>
References: <89513@nixpkgs.nixlore.dev> <89513.rc435642022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89513#discussion_r435870968
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -219,16 +219,7 @@ self: super: {
> [...]
> -  #   This is due to hnix currently having an upper bound of <0.5 on deriving-compat, works just fine with our current version 0.5.1 though
> -  # Does not support recent versions of "these".
> -  # https://github.com/haskell-nix/hnix/issues/514
> -  hnix =
> -    generateOptparseApplicativeCompletion "hnix" (
> -      dontCheck (doJailbreak (super.hnix.override { these = self.these_0_7_6; }))
> -    );
> +  hnix = dontCheck (super.hnix);

What was added:
  * `hnix`: unbroke it by removing from the list of `broken-packages`
  * `hnix`: added doc why `dontCheck`.
  * `hnix`: added doc why no `gen*Optparse*Completion`
  * rm `these ==0.7.6` since this package version was declared only to be a dep for old stalled `hnix` version, removed `these ==0.7.6` from `configuration-hackage2nix.yaml` and overrides for it (`these_0_7_6` in `configuration-common.nix `)
  * rebased unto current `haskell-updates`
