From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Wed, 16 Mar 2022 19:28:09 +0000
Message-ID: <162374.rc828372715@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc825279290@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc825279290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r828372715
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

GHC 8.8.4 and 8.10.7 also have an `enableHaddockProgram` argument, don't they?
