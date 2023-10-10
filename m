From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: fix build with clang 16
Date: Tue, 10 Oct 2023 12:05:41 +0000
Message-ID: <259862.rc1352329672@nixpkgs.nixlore.dev>
In-Reply-To: <259862.rc1350793246@nixpkgs.nixlore.dev>
References: <259862@nixpkgs.nixlore.dev> <259862.rc1350793246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259862#discussion_r1352329672
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
> @@ -6,22 +6,36 @@ tcl.mkTclDerivation rec {
> [...]
>    postPatch = ''
>      sed -i "s,/bin/stty,$(type -p stty),g" configure.in
> +    # `ioctl` requires including `sys/ioctl.h` on Darwin, which is safe to do unconditionally on Linux.
> +    sed -i "/#ifdef HAVE_TERMIOS/{n;n;g;d}" exp_win.c
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    # Darwin puts `openpty` in `util.h` not `pty.h` (unlike Linux).
> +    sed -i "s/#include <pty.h>/#include <util.h>/" pty_termios.c
>    '';

I’ve pushed an updated PR using a patch.
