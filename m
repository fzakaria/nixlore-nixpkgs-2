From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak mailctl
Date: Sat, 02 Sep 2023 13:04:54 +0000
Message-ID: <252899.rc1313826533@nixpkgs.nixlore.dev>
In-Reply-To: <252899.rc1313823646@nixpkgs.nixlore.dev>
References: <252899@nixpkgs.nixlore.dev> <252899.rc1313823646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252899#discussion_r1313826533
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2654,7 +2654,11 @@ with pkgs;
>    mainsail = callPackage ../applications/misc/mainsail { };
>  
>    # Does not build with default Haskell version because upstream uses a newer Cabal version.
> -  mailctl = haskell.packages.ghc94.callPackage ../tools/networking/mailctl { };
> +  mailctl = (haskell.packages.ghc94.callPackage ../tools/networking/mailctl {}).overrideScope (final: prev: {
> +    # Dependency twain requires an older version of http2, and we cannot safely

Oh, and unless there is a good reason prefer using haskellPackages over haskell.packages.ghc94 so that this override does not go stale.
