From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package bibutils fails to build on macOS 11.3
Date: Tue, 18 May 2021 10:33:39 +0000
Message-ID: <123542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123542
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the package `bibutils` produces a large number of compiler warnings, and then fails with

    ...
    risout.c:111:26: note: previous initialization is here
            [ 0 ... NUM_TYPES-1 ] = 0,
                                    ^
    8 warnings generated.
    ld: unknown option: -soname
    clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
    make[1]: *** [Makefile:83: libbibutils.so] Error 1
    make[1]: Target 'all' not remade because of errors.
    make: *** [Makefile:40: all] Error 2
    builder for '/nix/store/bqwyr2gywrffh3xrwplhi4sv7962d21r-bibutils-6.10.drv' failed with exit code 2
    error: build of '/nix/store/bqwyr2gywrffh3xrwplhi4sv7962d21r-bibutils-6.10.drv' failed

I have built bibutils by hand on macOS, without difficulty (I last tried it on 10.15), so it's not something intrinsically broken in the upstream package.  I hope, therefore, it just requires a minor tweak in the Nix package.

I note from [the package search](https://search.nixos.org/packages?channel=20.09&show=bibutils&from=0&size=50&sort=relevance&query=bibutils) that macOS isn't one of the listed supported platforms.

I'm a little uncertain how best to report my current environment, but:

  * OS : macOS 11.3.1
  * compiler: Apple clang version 11.0.3 (clang-1103.0.32.29) ; Target: x86_64-apple-darwin20.4.0
  * nix --version: nix (Nix) 2.3.9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123542
