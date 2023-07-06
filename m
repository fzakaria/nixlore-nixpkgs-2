From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: provide pkg-config alias files for libtinfo / libtic
Date: Thu, 06 Jul 2023 06:20:50 +0000
Message-ID: <241336.rc1253986798@nixpkgs.nixlore.dev>
In-Reply-To: <241336.rc1253730300@nixpkgs.nixlore.dev>
References: <241336@nixpkgs.nixlore.dev> <241336.rc1253730300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241336#discussion_r1253986798
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -139,6 +139,11 @@ stdenv.mkDerivation (finalAttrs: {
>        done
>      done
>  
> +    # add pkg-config aliases for libraries that are built-in to libncursesw
> +    for library in tinfo tic; do
> +      ln -svf ncursesw.pc $dev/lib/pkgconfig/$library.pc
> +    done
> +

AFAIU upstream build always tries to share the same chosen suffix across libraries: https://github.com/mirror/ncurses/blob/master/misc/Makefile.in#L138

Some systems (like `gentoo`) do install wide (`tinfow`) and non-wide (`tinfo`) ABI versions in a single package and there mixing `tinfo` and `tinfow` are disastrous: https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=63d949769e25176de0d879cbef2b7cd80348ad0f

It does not matter much in practice for `nixpkgs` as it builds only one version of `ncurses` ABI in a single derivation (and `nixpkgs` then adds symlinks to emulate other ABIs but dos not really provide non-wide versions). Up to you.
