From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assemblers for 8-bit chips
Date: Sun, 12 Sep 2021 01:09:53 +0000
Message-ID: <137142.rc706722770@nixpkgs.nixlore.dev>
In-Reply-To: <137142.rc706629521@nixpkgs.nixlore.dev>
References: <137142@nixpkgs.nixlore.dev> <137142.rc706629521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137142#discussion_r706722770
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/atasm/default.nix b/pkgs/development/compilers/atasm/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    zlib
> +  ];
> +
> +  preBuild = ''
> +    makeFlagsArray+=(

```
       > build flags: SHELL=/nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/bash -C ./src CC=cc USEZ=\"-DZLIB_CAPABLE -I/nix/store/dc3r2nbhckwn41hq5vaxxbj7z0lqdwb1-zlib-1.2.11/include\" ZLIB=\"-L/nix/store/dc3r2nbhckwn41hq5vaxxbj7z0lqdwb1-zlib-1.2.11/lib -lz\" UNIX=\"-DUNIX\"
       > make: Entering directory '/build/atasm109/src'
       > cc -g -Wall "-DZLIB_CAPABLE  "-DUNIX"  -c asm.c
       > /nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/bash: -c: line 0: unexpected EOF while looking for matching `"'
       > /nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/bash: -c: line 1: syntax error: unexpected end of file
       > make: *** [Makefile:29: asm.o] Error 1
       > make: Leaving directory '/build/atasm109/src'
       For full logs, run 'nix log /nix/store/az0zws725h9rk6paagw9dshxcbwjsr69-atasm-1.09.drv'.
```
