From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.packages.ghc96: Build fixes
Date: Wed, 26 Jul 2023 02:42:57 +0000
Message-ID: <245326.rc1274309286@nixpkgs.nixlore.dev>
In-Reply-To: <245326.patch.e45b99dfb50a@nixpkgs.nixlore.dev>
References: <245326@nixpkgs.nixlore.dev> <245326.patch.e45b99dfb50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245326#discussion_r1274309286
X-GitHub-Login: cdepillabout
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

Could you fetch this patch from upstream somehow?  Maybe pulling a diff for a single file from a specific commit?  There should be a few examples of this in the other `configuration-*` files.

We generally try to pull patches from upstream if at all possible rather than committing them to Nixpkgs.

Other than that, this PR LGTM!  Thanks
