From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Sat, 25 Feb 2023 18:33:54 +0000
Message-ID: <205814.rc1117960626@nixpkgs.nixlore.dev>
In-Reply-To: <205814.rc1111228657@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev> <205814.rc1111228657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#discussion_r1117960626
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -214,4 +214,20 @@ in {
> [...]
> +  gi-atk = __CabalEagerPkgConfigWorkaround super.gi-atk;
> +  gi-cairo = __CabalEagerPkgConfigWorkaround super.gi-cairo;
> +  gi-gdk = __CabalEagerPkgConfigWorkaround super.gi-gdk;
> +  gi-gdkpixbuf = __CabalEagerPkgConfigWorkaround super.gi-gdkpixbuf;
> +  gi-gdk_4_0_5 = __CabalEagerPkgConfigWorkaround super.gi-gdk_4_0_5;
> +  gi-gio = __CabalEagerPkgConfigWorkaround super.gi-gio;
> +  gi-glib = __CabalEagerPkgConfigWorkaround super.gi-glib;
> +  gi-gmodule = __CabalEagerPkgConfigWorkaround (overrideCabal (drv: {libraryPkgconfigDepends = [pkgs.glib];}) super.gi-gmodule);

Done in bb62d57a851, you should be able to rebase and simplify this rebase.
