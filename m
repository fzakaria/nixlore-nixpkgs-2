From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Wed, 09 Aug 2023 10:44:09 +0000
Message-ID: <243619.rc1288295691@nixpkgs.nixlore.dev>
In-Reply-To: <243619.patch.640b562659af@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.patch.640b562659af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1288295691
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -326,7 +326,8 @@ stdenv.mkDerivation (rec {
>    # `--with` flags for libraries needed for RTS linker
>    configureFlags = [
>      "--datadir=$doc/share/doc/ghc"
> -    "--with-curses-includes=${ncurses.dev}/include" "--with-curses-libraries=${ncurses.out}/lib"
> +    "--with-curses-includes=${pkgsBuildHost.ncurses.dev}/include"
> +    "--with-curses-libraries=${pkgsBuildHost.ncurses.out}/lib"

Why does this matter? Isn't `terminfo` disabled as soon as there is any kind of cross compilation happening? Then it would make more sense to pass these flags only conditionally.
