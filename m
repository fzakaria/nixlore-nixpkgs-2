From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: provide pkg-config alias files for libtinfo / libtic
Date: Wed, 05 Jul 2023 23:05:59 +0000
Message-ID: <241336.rc1253739554@nixpkgs.nixlore.dev>
In-Reply-To: <241336.rc1253730300@nixpkgs.nixlore.dev>
References: <241336@nixpkgs.nixlore.dev> <241336.rc1253730300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241336#discussion_r1253739554
X-GitHub-Login: delroth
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

Checking https://packages.debian.org/bookworm/amd64/libncurses-dev/filelist which builds in split mode, it doesn't seem like tinfo/tic ever have a wide version. I guess I could symlink to ncurses.pc always? WDYT?
