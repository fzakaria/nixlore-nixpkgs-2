From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Thu, 26 May 2022 00:49:32 +0000
Message-ID: <168413.rc882226542@nixpkgs.nixlore.dev>
In-Reply-To: <168413.rc881473254@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev> <168413.rc881473254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#discussion_r882226542
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libidn2/default.nix b/pkgs/development/libraries/libidn2/default.nix
> @@ -20,9 +22,19 @@ stdenv.mkDerivation rec {
> [...]
> +  # works around the fact that autoreconf'ing libidn2 causes it to insist on gtk-doc being present
> +  GTKDOCIZE = "echo";
> +
>    # The above patch causes the documentation to be regenerated, so the
>    # documentation tools are required.
> -  nativeBuildInputs = optionals stdenv.isDarwin [ help2man texinfo ];
> +  nativeBuildInputs = [
> +    # libidn2's Makefile forces an autoreconf if it notices changes to the ./configure script

Here is the error message you get without `autoreconfHook`; I'm still working on pinpointing the conditional that `libidn2` uses to decide that this is necessary:
```
make[3]: Entering directory '/build/libidn2-2.3.2/doc'
 cd .. && /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/bash /build/libidn2-2.3.2/build-aux/missing automake-1.16 --gnu doc/Makefile
/build/libidn2-2.3.2/build-aux/missing: line 81: automake-1.16: command not found
WARNING: 'automake-1.16' is missing on your system.
         You should only need it if you modified 'Makefile.am' or
         'configure.ac' or m4 files included by 'configure.ac'.
         The 'automake' program is part of the GNU Automake package:
         <https://www.gnu.org/software/automake>
         It also requires GNU Autoconf, GNU m4 and Perl in order to run:
         <https://www.gnu.org/software/autoconf>
         <https://www.gnu.org/software/m4/>
         <https://www.perl.org/>
make[3]: *** [Makefile:1414: Makefile.in] Error 127
make[3]: Leaving directory '/build/libidn2-2.3.2/doc'
make[2]: *** [Makefile:2122: Makefile.gdoc] Error 2
make[2]: Leaving directory '/build/libidn2-2.3.2/doc'
make[1]: *** [Makefile:1401: all-recursive] Error 1
make[1]: Leaving directory '/build/libidn2-2.3.2'
make: *** [Makefile:1309: all] Error 2
note: keeping build directory '/tmp/nix-build-libidn2-2.3.2.drv-1'
```
