From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.dhall-nix{,pkgs}: unbreak by allowing hnix 0.13
Date: Sun, 16 May 2021 05:26:07 +0000
Message-ID: <123094.rc633044437@nixpkgs.nixlore.dev>
In-Reply-To: <123094.patch.08d32364b1ae@nixpkgs.nixlore.dev>
References: <123094@nixpkgs.nixlore.dev> <123094.patch.08d32364b1ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123094#discussion_r633044437
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -943,7 +943,16 @@ self: super: {
> [...]
>    dhall-json = generateOptparseApplicativeCompletions ["dhall-to-json" "dhall-to-yaml"] (dontCheck super.dhall-json);
> -  dhall-nix = generateOptparseApplicativeCompletion "dhall-to-nix" super.dhall-nix;
> +  # dhall-nix, dhall-nixpkgs: pull updated cabal files with updated bounds.
> +  # Remove at next hackage update.
> +  dhall-nix = generateOptparseApplicativeCompletion "dhall-to-nix" (overrideCabal super.dhall-nix {
> +    revision = "2";
> +    editedCabalFile = "1w90jrkzmbv5nasafkkv0kyfmnqkngldx2lr891113h2mqbbr3wx";
> +  });

Nice, I didn't realize it was this easy to get a new revision from Hackage.
