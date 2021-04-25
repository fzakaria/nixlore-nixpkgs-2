From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Sun, 25 Apr 2021 08:22:21 +0000
Message-ID: <120249.rc619773920@nixpkgs.nixlore.dev>
In-Reply-To: <120249@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r619773920
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell-setBuildTarget/default.nix b/pkgs/test/haskell-setBuildTarget/default.nix
> @@ -0,0 +1,26 @@
> +{ pkgs, haskellPackages }: with pkgs.haskell.lib;
> +
> +
> +let
> +  drv     = haskellPackages.callCabal2nix "haskell-setBuildTarget" ./. {};

Ah, sorry I didn't catch this earlier.  `callCabal2nix` actually won't work here because it does IFD.  This won't work on Hydra.

I think ofborg catches this, since evaluation still fails (https://gist.github.com/GrahamcOfBorg/4c5ca9d702aead273a0b8cedf6cb9fe1), but from the error message it is not clear what is going on.

@Fresheyeball could you rewrite this so it doesn't use IFD?  Inlining the output from `cabal2nix` would probably be the easiest way to get this working.
