From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.purescript: get building again
Date: Wed, 10 Nov 2021 11:40:09 +0000
Message-ID: <145310.rc746506419@nixpkgs.nixlore.dev>
In-Reply-To: <145310.rc746425250@nixpkgs.nixlore.dev>
References: <145310@nixpkgs.nixlore.dev> <145310.rc746425250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145310#discussion_r746506419
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -976,23 +976,48 @@ self: super: {
> [...]
> +  purescript-cst = doJailbreak super.purescript-cst;
>  
> -      # Haddocks for PureScript can't be built.
> -      # https://github.com/purescript/purescript/pull/3745
> -      dontHaddockPurescript = dontHaddock jailBrokenPurescript;
> -    in
> -    # Generate shell completions
> -    generateOptparseApplicativeCompletion "purs" dontHaddockPurescript;

Oh good catch, accidentally removed this!
