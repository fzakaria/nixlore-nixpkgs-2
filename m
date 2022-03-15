From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Tue, 15 Mar 2022 11:08:34 +0000
Message-ID: <162374.rc826847355@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc825279290@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc825279290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r826847355
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -55,7 +55,7 @@ in
>  , changelog ? null
>  , mainProgram ? null
>  , doCoverage ? false
> -, doHaddock ? !(ghc.isHaLVM or false)
> +, doHaddock ? !(ghc.isHaLVM or false) && ghc.hasHaddock

Ok, did it this way. I also added `hasHaddock` to `ghcHEAD`, so the main versions are covered.
