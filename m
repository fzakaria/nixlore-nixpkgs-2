From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: split into libxcrypt, libxcrypt-headers
Date: Tue, 27 Jun 2023 00:25:24 +0000
Message-ID: <239485.c1608523692@nixpkgs.nixlore.dev>
In-Reply-To: <239485@nixpkgs.nixlore.dev>
References: <239485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239485#issuecomment-1608523692
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't you just reuse the headers from buildPackages.libxcrypt?

Yep! I was a bit hesitant to do this at first, but it looks like compiler-rt never links against libxcrypt itself. The sanitizers just use the headers to figure out struct sizes. I added a `disallowedReferences = [ buildPackages.libxcrypt];` too just in case

> Can you share what build you are attempting?

Of course, context always helps :) compiler-rt-libc is only ever used on android right now, when it should (AFAICS) be used in pretty much any environment that isn't embedded. The main thing is that sanitizers don't work without libc.

I need to get this split up and tested on darwin plus other platforms, but here's the WIP https://github.com/rivosinc/nixpkgs/commit/acddfc390b76285c8e2ef37f6773570d9243ef6d

For this PR in particular, the circular dep we get with the above WIP is:
`stdenv -> clang-wrapper -> libcxx -> libcxxabi -> libunwind -> compiler-rt-libc -> libxcrypt -> stdenv`

with nixpkgs instantiated like
```nix
let
  pkgs = import ./default.nix {
    crossSystem = {
      config = "riscv64-unknown-linux-gnu";
      useLLVM = true;
      system = "riscv64-linux";
    };
    overlays = [
      (final: prev: {
        llvmPackages = prev.llvmPackages_16;
      })
    ];
  };
in
  pkgs.hello
```
