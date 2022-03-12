From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Sat, 12 Mar 2022 10:10:35 +0000
Message-ID: <162374.rc825279290@nixpkgs.nixlore.dev>
In-Reply-To: <162374.patch.87e418c6b31f@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.patch.87e418c6b31f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r825279290
X-GitHub-Login: sternenseemann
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

The remaining GHCs (8.8.4, 8.10.7, HEAD) need this annotation as well, e. g. `ghc*Binary`, but also `ghcjs`, see the current eval error as per ofborg.
