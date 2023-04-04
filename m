From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghcWithPackages: fix dylib path issues of the boot libraries for GHC 9.6.
Date: Tue, 04 Apr 2023 02:54:34 +0000
Message-ID: <224542.c1495270213@nixpkgs.nixlore.dev>
In-Reply-To: <224542@nixpkgs.nixlore.dev>
References: <224542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224542#issuecomment-1495270213
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. On my laptop (Apple M1 macos 13.2.1), with the current master, when entering into a shell with ghcWithPackages env and run ghci:
```
% nix-shell -E 'let pkgs = import ./. {}; hsenv = pkgs.haskell.packages.ghc961.ghcWithPackages (p: [ p.acme-missiles ]);  in pkgs.mkShell { buildInputs = [ hsenv ]; }'

[nix-shell:~/repo/srcc/nixpkgs]$ ghc --interactive 
GHCi, version 9.6.1: https://www.haskell.org/ghc/  :? for help

<no location info>: warning: [-Wmissed-extra-shared-lib]
    dlopen(libHSghc-prim-0.10.0.dylib, 0x0005): tried: 'libHSghc-prim-0.10.0.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibHSghc-prim-0.10.0.dylib' (no such file), '/nix/store/s48ax821qnav0mlp4k59b1i23pisyj3r-ghc-9.6.1/lib/ghc-9.6.1/lib/aarch64-osx-ghc-9.6.1/libHSghc-prim-0.10.0.dylib' (no such file), '/nix/store/21fn46279sjpqqqqsy2cnkxr3rqzbwq6-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libHSghc-prim-0.10.0.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/21fn46279sjpqqqqsy2cnkxr3rqzbwq6-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libHSghc-prim-0.10.0.dylib' (no such file), '/nix/store/s48ax821qnav0mlp4k59b1i23pisyj3r-ghc-9.6.1/lib/ghc-9.6.1/bin/../lib/aarch64-osx-ghc-9.6.1/libHSghc-prim-0.10.0.dylib' (no such file), '$ORIGIN/../../../lib/aarch64-osx-ghc-9.6.1/libHSghc-prim-0.10.0.dylib' (no such file), '/nix/store/21fn46279sjpqqqqsy2cnkxr3rqzbwq6-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libHSghc-prim-0.10.0.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/21fn46279sjpqqqqsy2cnkxr3rqzbwq6-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libHSghc-prim-0.10.0.dylib' (no such file), '/usr/lib/libHSghc-prim-0.10.0.dylib' (no such file, not in dyld cache), 'libHSghc-prim-0.10.0.dylib' (no such file), '/usr/local/lib/libHSghc-prim-0.10.0.dylib' (no such file), '/usr/lib/libHSghc-prim-0.10.0.dylib' (no such file, not in dyld cache)
    It's OK if you don't want to use symbols from it directly.
    (the package DLL is loaded by the system linker
     which manages dependencies by itself).

<no location info>: warning: [-Wmissed-extra-shared-lib]
    dlopen(libHSbase-4.18.0.0.dylib, 0x0005): tried: 'libHSbase-4.18.0.0.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibHSbase-4.18.0.0.dylib' (no such file), '/nix/store/s48ax821qnav0mlp4k59b1i23pisyj3r-ghc-9.6.1/lib/ghc-9.6.1/lib/aarch64-osx-ghc-9.6.1/libHSbase-4.18.0.0.dylib' (no such file), '/nix/store/21fn46279sjpqqqqsy2cnkxr3rqzbwq6-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libHSbase-4.18.0.0.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/21fn46279sjpqqqqsy2cnkxr3rqzbwq6-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libHSbase-4.18.0.0.dylib' (no such file), '/nix/store/s48ax821qnav0mlp4k59b1i23pisyj3r-ghc-9.6.1/lib/ghc-9.6.1/bin/../lib/aarch64-osx-ghc-9.6.1/libHSbase-4.18.0.0.dylib' (no such file), '$ORIGIN/../../../lib/aarch64-osx-ghc-9.6.1/libHSbase-4.18.0.0.dylib' (no such file), '/nix/store/21fn46279sjpqqqqsy2cnkxr3rqzbwq6-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libHSbase-4.18.0.0.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/21fn46279sjpqqqqsy2cnkxr3rqzbwq6-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libHSbase-4.18.0.0.dylib' (no such file), '/usr/lib/libHSbase-4.18.0.0.dylib' (no such file, not in dyld cache), 'libHSbase-4.18.0.0.dylib' (no such file), '/usr/local/lib/libHSbase-4.18.0.0.dylib' (no such file), '/usr/lib/libHSbase-4.18.0.0.dylib' (no such file, not in dyld cache)
    It's OK if you don't want to use symbols from it directly.
    (the package DLL is loaded by the system linker
     which manages dependencies by itself).
ghci> :q
Leaving GHCi.
```
So you see errors on missing dynamic libraries.

With this branch,
```
% nix-shell -E 'let pkgs = import ./. {}; hsenv = pkgs.haskell.packages.ghc961.ghcWithPackages (p: [ p.acme-missiles ]);  in pkgs.mkShell { buildInputs = [ hsenv ]; }'

[nix-shell:~/repo/srcc/nixpkgs]$ ghc --interactive 
GHCi, version 9.6.1: https://www.haskell.org/ghc/  :? for help
ghci> :q
Leaving GHCi.
```
no such errors.
