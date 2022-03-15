From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Tue, 15 Mar 2022 09:09:58 +0000
Message-ID: <162374.rc826734969@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc825279290@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc825279290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r826734969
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

> What about just doing `&& (ghc.hasHaddock or true)`?

Also works and probably a smart move since it means that we don't have to commit to having this attribute forever.
