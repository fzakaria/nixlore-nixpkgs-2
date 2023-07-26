From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.packages.ghc96: Build fixes
Date: Wed, 26 Jul 2023 03:23:54 +0000
Message-ID: <245326.rc1274331632@nixpkgs.nixlore.dev>
In-Reply-To: <245326.rc1274309286@nixpkgs.nixlore.dev>
References: <245326@nixpkgs.nixlore.dev> <245326.rc1274309286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245326#discussion_r1274331632
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -63,13 +63,20 @@ in {
> [...]
> 
>    # the dontHaddock is due to a GHC panic. might be this bug, not sure.
>    # https://gitlab.haskell.org/ghc/ghc/-/issues/21619
>    hedgehog = dontHaddock super.hedgehog;
> 
> +  # Cherry-pick GHC 9.4 changes from hnix master branch
> +  hnix = appendPatches [
> +    ./patches/hnix-compat-for-ghc-9.4.patch

I added a message to the patch noting that it's a backport.
