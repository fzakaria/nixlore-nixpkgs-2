From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 16:25:36 +0000
Message-ID: <209870.rc1103831225@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1093810402@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1093810402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103831225
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/external-bootstrap.nix b/pkgs/development/compilers/gcc/common/external-bootstrap.nix
> @@ -0,0 +1,166 @@
> [...]
> +        rm -f $out/lib/libgcc_s.so*
> +      '' + lib.optionalString enableLibGccOutput (''
> +        # move libgcc from lib to its own output (libgcc)
> +        mkdir -p $libgcc/lib
> +        mv    $lib/lib/libgcc_s.so       $libgcc/lib/
> +        mv    $lib/lib/libgcc_s.so.1     $libgcc/lib/
> +        ln -s $libgcc/lib/libgcc_s.so   $lib/lib/
> +        ln -s $libgcc/lib/libgcc_s.so.1 $lib/lib/

> Does it work on `darwin` with it's `.dylib` suffix?  Does it have to? 

`enableExternalBootstrap` is never `true` on Darwin.  Darwin has its own special `stdenv`-bootstrap that is totally separate from `pkgs/stdenv/linux`.  I did not touch it.

> Why singling out `libgcc_s.so`?

This is explained in the comment added to `glibc/default.nix` ("glibc needs to `dlopen()` `libgcc_s.so`...").

> Same question for pkgsStatic.

glibc doesn't support static linking, so no.
