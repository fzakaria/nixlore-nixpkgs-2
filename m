From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 09:08:12 +0000
Message-ID: <243619.rc1544265523@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1288295691@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1288295691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1544265523
X-GitHub-Login: AlexandreTunstall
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

It is supposedly disabled, but something still ends up using ncurses.
