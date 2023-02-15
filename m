From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Wed, 15 Feb 2023 15:29:45 +0000
Message-ID: <205814.rc1107279511@nixpkgs.nixlore.dev>
In-Reply-To: <205814.patch.cd0bfaf0c6cd@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev> <205814.patch.cd0bfaf0c6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#discussion_r1107279511
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -203,4 +203,12 @@ in {
>    fourmolu = overrideCabal (drv: {
>      libraryHaskellDepends = drv.libraryHaskellDepends ++ [ self.file-embed ];
>    }) (disableCabalFlag "fixity-th" super.fourmolu);
> +  # haskell-gi

You'll want to use `__CabalEagerPkgConfigWorkaround` for all of these like this:

https://github.com/NixOS/nixpkgs/blob/d05e6727a2b511106ace4e08a9ce2a5cf17dde92/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix#L203-L210

Also please put your overrides next to those, so they'll be easier to clean up.
