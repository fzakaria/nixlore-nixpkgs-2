From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Thu, 03 Mar 2022 21:05:31 +0000
Message-ID: <162374.rc819062282@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc818804084@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc818804084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r819062282
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12445,7 +12449,11 @@ with pkgs;
>    # the withPackages wrapper available. In the final cross-compiled package set
>    # however, targetPackages won't be populated, so we need to fall back to the
>    # plain, cross-compiled compiler (which is only theoretical at the moment).
> -  ghc = targetPackages.haskellPackages.ghc or haskell.compiler.ghc902;
> +  ghc = dontRecurseIntoAttrs

I messed up by copying one too many lines from the other change. Thanks.
