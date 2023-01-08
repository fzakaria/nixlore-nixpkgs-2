From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskellPackages: update stackage and hackage
Date: Sun, 08 Jan 2023 20:11:50 +0000
Message-ID: <192852.rc1064195874@nixpkgs.nixlore.dev>
In-Reply-To: <192852.patch.dec0fefd52d5@nixpkgs.nixlore.dev>
References: <192852@nixpkgs.nixlore.dev> <192852.patch.dec0fefd52d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192852#discussion_r1064195874
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -154,11 +154,18 @@ self: super: builtins.intersectAttrs super {
>    # Add necessary reference to gtk3 package
>    gi-dbusmenugtk3 = addPkgconfigDepend pkgs.gtk3 super.gi-dbusmenugtk3;
>  
> -  hs-mesos = overrideCabal (drv: {
> -    # Pass _only_ mesos; the correct protobuf is propagated.
> -    extraLibraries = [ pkgs.mesos ];
> -    preConfigure = "sed -i -e /extra-lib-dirs/d -e 's|, /usr/include, /usr/local/include/mesos||' hs-mesos.cabal";
> -  }) super.hs-mesos;

@sternenseemann you forgot to remove https://github.com/NixOS/nixpkgs/blob/6b2d239024f405d60d98d12f8f31dcfd42ee6a94/pkgs/top-level/packages-config.nix#L37
