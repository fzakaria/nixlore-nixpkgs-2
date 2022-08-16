From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamplsolver: add darwin support
Date: Tue, 16 Aug 2022 17:55:53 +0000
Message-ID: <186878.rc947087862@nixpkgs.nixlore.dev>
In-Reply-To: <186878.rc946749592@nixpkgs.nixlore.dev>
References: <186878@nixpkgs.nixlore.dev> <186878.rc946749592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186878#discussion_r947087862
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libamplsolver/default.nix b/pkgs/development/libraries/science/math/libamplsolver/default.nix
> @@ -9,19 +9,23 @@ stdenv.mkDerivation rec {
> [...]
> +    [ ./libamplsolver-darwin.patch ];
>  
>    installPhase = ''
>      runHook preInstall
>      pushd sys.`uname -m`.`uname -s`
>      install -D -m 0644 *.h -t $out/include
> -    install -D -m 0644 *.so* -t $out/lib
> +    install -D -m 0644 *.${if stdenv.isLinux then "so" else "dylib"}* -t $out/lib

I'm not sure that works:

```
make[1]: Leaving directory '/private/tmp/nix-build-libamplsolver-20211109.drv-0/solvers/sys.arm64.Darwin'
installing
/private/tmp/nix-build-libamplsolver-20211109.drv-0/solvers/sys.arm64.Darwin /private/tmp/nix-build-libamplsolver-20211109.drv-0/solvers
install: missing file operand
Try 'install --help' for more information.
error: builder for '/nix/store/0wmv556rabbhr4xbgdwzgizdp8a9611d-libamplsolver-20211109.drv' failed with exit code 1;
       last 10 log lines:
       > a - xp1known.o
       > a - xp2known.o
       > ranlib amplsolver.a || true
       > clang -c -O funcadd0.c
       > clang -fpic -shared -Wl,-all_load amplsolver.a -o libamplsolver.dylib
       > make[1]: Leaving directory '/private/tmp/nix-build-libamplsolver-20211109.drv-0/solvers/sys.arm64.Darwin'
       > installing
       > /private/tmp/nix-build-libamplsolver-20211109.drv-0/solvers/sys.arm64.Darwin /private/tmp/nix-build-libamplsolver-20211109.drv-0/solvers
       > install: missing file operand
       > Try 'install --help' for more information.
```
