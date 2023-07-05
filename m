From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: provide pkg-config alias files for libtinfo / libtic
Date: Wed, 05 Jul 2023 22:49:42 +0000
Message-ID: <241336.rc1253730300@nixpkgs.nixlore.dev>
In-Reply-To: <241336.patch.958f27af752b@nixpkgs.nixlore.dev>
References: <241336@nixpkgs.nixlore.dev> <241336.patch.958f27af752b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241336#discussion_r1253730300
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

It might be slightly cleaner to create `tinfow.pc -> ncursesw.pc`, `tinfo.pc -> ncurses.pc`. Otherwise LGTM.
