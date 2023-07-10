From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: provide pkg-config alias files for libtinfo / libtic
Date: Mon, 10 Jul 2023 21:40:13 +0000
Message-ID: <241336.rc1258941061@nixpkgs.nixlore.dev>
In-Reply-To: <241336.rc1253730300@nixpkgs.nixlore.dev>
References: <241336@nixpkgs.nixlore.dev> <241336.rc1253730300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241336#discussion_r1258941061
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

Pushed a new version of this PR:

```
$ ls -l /nix/store/gpildrn5fywjjaw3yslx9dp6ryzcnyi4-ncurses-6.4-dev/lib/pkgconfig
total 28K
dr-xr-xr-x  2 root root 4.0K Jan  1  1970 .
dr-xr-xr-x  3 root root 4.0K Jan  1  1970 ..
lrwxrwxrwx  9 root root    8 Jan  1  1970 form.pc -> formw.pc
-r--r--r--  2 root root  642 Jan  1  1970 formw.pc
lrwxrwxrwx  9 root root    8 Jan  1  1970 menu.pc -> menuw.pc
-r--r--r--  2 root root  642 Jan  1  1970 menuw.pc
lrwxrwxrwx  9 root root   13 Jan  1  1970 ncurses++.pc -> ncurses++w.pc
lrwxrwxrwx 13 root root   11 Jan  1  1970 ncurses.pc -> ncursesw.pc
-r--r--r--  2 root root  674 Jan  1  1970 ncurses++w.pc
-r--r--r--  2 root root  633 Jan  1  1970 ncursesw.pc
lrwxrwxrwx  9 root root    9 Jan  1  1970 panel.pc -> panelw.pc
-r--r--r--  2 root root  644 Jan  1  1970 panelw.pc
lrwxrwxrwx  3 root root   10 Jan  1  1970 tic.pc -> ncurses.pc
lrwxrwxrwx 13 root root   11 Jan  1  1970 ticw.pc -> ncursesw.pc
lrwxrwxrwx  3 root root   10 Jan  1  1970 tinfo.pc -> ncurses.pc
lrwxrwxrwx 13 root root   11 Jan  1  1970 tinfow.pc -> ncursesw.pc
```
