From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Sun, 11 Jul 2021 09:27:31 +0000
Message-ID: <129904.rc667451306@nixpkgs.nixlore.dev>
In-Reply-To: <129904.patch.95172d9ebefc@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.patch.95172d9ebefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r667451306
X-GitHub-Login: veprbl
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

The `autoconf`,  `authomake`, `bison`, `texinfo`, `perl`, `rsync` and `gawk` all likely should be in `nativeBuildInputs` unless they are used as runtime dependencies. Also I assume you remembered to try using `autoreconfHook`, right?
