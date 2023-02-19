From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Sun, 19 Feb 2023 12:38:56 +0000
Message-ID: <205814.rc1111228753@nixpkgs.nixlore.dev>
In-Reply-To: <205814.patch.cd0bfaf0c6cd@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev> <205814.patch.cd0bfaf0c6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#discussion_r1111228753
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -214,4 +214,20 @@ in {
>    # failing during the Setup.hs phase: https://github.com/gtk2hs/gtk2hs/issues/323.
>    gtk2hs-buildtools = appendPatch ./patches/gtk2hs-buildtools-fix-ghc-9.4.x.patch super.gtk2hs-buildtools;
>  
> +  haskell-gi-base = __CabalEagerPkgConfigWorkaround super.haskell-gi-base;

Still should be moved to be grouped with the other `__CabalEagerPkgConfigWorkaround` overrides above.
