From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Wed, 09 Mar 2022 20:08:28 +0000
Message-ID: <162374.rc823044013@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc822650477@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc822650477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r823044013
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12490,7 +12494,11 @@ with pkgs;
>    # the withPackages wrapper available. In the final cross-compiled package set
>    # however, targetPackages won't be populated, so we need to fall back to the
>    # plain, cross-compiled compiler (which is only theoretical at the moment).
> -  ghc = targetPackages.haskellPackages.ghc or haskell.compiler.ghc902;
> +  ghc = dontRecurseIntoAttrs

It seems so. Fixed, again.
