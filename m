From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.sdl2-gfx
Date: Sun, 05 Nov 2023 16:06:34 +0000
Message-ID: <260863.c1793778018@nixpkgs.nixlore.dev>
In-Reply-To: <260863@nixpkgs.nixlore.dev>
References: <260863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260863#issuecomment-1793778018
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using

```
nix-build -E 'with import ./. {}; with haskell.lib.compose; overrideCabal { __propagatePkgConfigDepends = true; configureFlags = [ "-v3" ]; } haskellPackages.sdl2-gfx'
```

the issue reveals itself: Cabal attempts a linker test using the found libraries via `pkg-config` which includes an `-lSDL2` directive (thus the uppercase SDL2 in the error message). Due to propagation, the argument list is too long and execve will fail somewhere. Consequently, we'll have to employ similar workarounds as for the `gi` packages as shown in #265678.
