From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.x: fix cross compilation to windows
Date: Sat, 31 Jul 2021 11:37:10 +0000
Message-ID: <132199.rc680348379@nixpkgs.nixlore.dev>
In-Reply-To: <132199@nixpkgs.nixlore.dev>
References: <132199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132199#discussion_r680348379
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -158,6 +160,11 @@ stdenv.mkDerivation (rec {
>      # Fix documentation configuration which causes a syntax error with sphinx 4.*
>      # See https://gitlab.haskell.org/ghc/ghc/-/issues/19962, remove at 8.10.6.
>      ./sphinx-4-configuration.patch
> +
> +    (fetchpatch {

Can you add an annotation in a comment above this on what it does / why it is needed and whether it has been upstreamed.

Is this change included in Cabal 3.4? If yes, I guess GHC 8.8.4 will also need this patch, if no practically all GHCs we have in nixpkgs.
