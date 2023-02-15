From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Wed, 15 Feb 2023 14:29:23 +0000
Message-ID: <205814.rc1107199340@nixpkgs.nixlore.dev>
In-Reply-To: <205814.patch.cd0bfaf0c6cd@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev> <205814.patch.cd0bfaf0c6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#discussion_r1107199340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -203,4 +203,12 @@ in {
> [...]
>    }) (disableCabalFlag "fixity-th" super.fourmolu);
> +  # haskell-gi
> +  haskell-gi-base = addBuildDepend pkgs.pcre2 super.haskell-gi-base;
> +  gi-cairo = addBuildDepend pkgs.xorg.libXdmcp super.gi-cairo;
> +  gi-harfbuzz = addBuildDepend pkgs.freetype super.gi-harfbuzz;
> +  gi-gio = addBuildDepends [pkgs.libuuid pkgs.libselinux pkgs.libsepol pkgs.pcre] super.gi-gio;
> +  gi-pango = addBuildDepends [pkgs.fribidi pkgs.libthai pkgs.libdatrie pkgs.xorg.libXdmcp] super.gi-pango;
> +  gi-gdk = addBuildDepends [pkgs.libxkbcommon pkgs.epoxy] super.gi-gdk;

```suggestion
  gi-gio = addBuildDepends (with pkgs; [ libuuid libselinux libsepol pcre ]) super.gi-gio;
  gi-pango = addBuildDepends (with pkgs; [ fribidi libthai libdatrie xorg.libXdmcp ]) super.gi-pango;
  gi-gdk = addBuildDepends (with pkgs; [ libxkbcommon epoxy ]) super.gi-gdk;
```
