From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Tue, 13 Jul 2021 16:37:46 +0000
Message-ID: <129904.rc668933501@nixpkgs.nixlore.dev>
In-Reply-To: <129904.rc667451306@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.rc667451306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r668933501
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idutils/default.nix b/pkgs/tools/misc/idutils/default.nix
> @@ -1,27 +1,31 @@
> [...]
> +    (cd gnulib-tests; rm -r !(Makefile.am))
> +    shopt -u extglob
> +    substituteInPlace ./configure.ac --replace "AC_PREREQ(2.61)" "AC_PREREQ(2.64)"
> +    ./bootstrap --force --gnulib-srcdir=${gnulib} --skip-po --bootstrap-sync --no-git
>      '';
>  
> -  buildInputs = lib.optional stdenv.isLinux emacs;
> +  buildInputs = [ gnulib autoconf bison automake gettext gperf texinfo perl rsync gawk ] ++ lib.optional stdenv.isLinux emacs;

Fixed nativeBuildInputs.  Regarding autoreconfHook, idutils requires gnulib's bootstrap to copy parts of gnulib into the idutils build tree. Then, bootstrap invokes the autotools in a special order (see below). This process subsumes the autoreconHook

```make
# NOTE: we have to be careful to run both autopoint and libtoolize
# before gnulib-tool, since gnulib-tool is likely to provide newer
# versions of files "installed" by these two programs.
# Then, *after* gnulib-tool (see below), we have to be careful to
# run autoreconf in such a way that it does not run either of these
# two just-pre-run programs.
```
