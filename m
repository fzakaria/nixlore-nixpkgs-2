From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Sun, 21 Aug 2022 18:57:10 +0000
Message-ID: <185507.rc950886698@nixpkgs.nixlore.dev>
In-Reply-To: <185507.rc950886324@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.rc950886324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r950886698
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -109,98 +114,118 @@ stdenv.mkDerivation rec {
> [...]
> +  # Grep'd string changed with gdb 12
> +  + ''
>      substituteInPlace druntime/test/exceptions/Makefile \
>        --replace 'in D main (' 'in _Dmain ('
>    ''
>  
> +  # We're using gnused on all platforms
> +  + ''

Please elaborate why. Not patching this breaks the tests on Darwin because it detects OSX and tries to use bsdsed-style flag formatting, which makes the gnused in the stdenv reject the command.
