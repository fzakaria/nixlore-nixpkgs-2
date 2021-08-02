From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.x: fix cross compilation to windows
Date: Mon, 02 Aug 2021 01:43:07 +0000
Message-ID: <132199.rc680604270@nixpkgs.nixlore.dev>
In-Reply-To: <132199.rc680348379@nixpkgs.nixlore.dev>
References: <132199@nixpkgs.nixlore.dev> <132199.rc680348379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132199#discussion_r680604270
X-GitHub-Login: alexfmpe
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

Huh, didn't mean to add this patch unconditionally, as non-cross has been working fine. 

> Is this change included in Cabal 3.4

Issue's still open, doesn't look like it's been fixed. Patch might be upstreamable though?

Pushed new version including it for cross only, and with a link to upstream issue.
