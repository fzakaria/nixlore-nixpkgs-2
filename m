From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Tue, 17 Sep 2024 21:26:26 +0000
Message-ID: <144747.c2356965376@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-2356965376
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
> I'm able to reproduce the issue this PR aims to solve:
> 
> ```nix
>       pkgs = import nixpkgs {
>         config.replaceStdenv = { pkgs }: pkgs.clangStdenv;
>       };
> ```

I'm not able to reproduce with a file `nixpkgs-144747-bis.nix` (adapted from the earlier reproducer) with content:
````nix
{ useFix ? false }:

let
  nixpkgs = if useFix then
    (builtins.fetchGit {
      url = "https://github.com/dguibert/nixpkgs";
      ref = "refs/heads/dg/fix-replacestdenv-coreutils";
    })
    else
    (builtins.fetchGit {
      url = "https://github.com/NixOS/nixpkgs";
      ref = "refs/heads/staging";
    });
    pkgs = import nixpkgs {
      config.replaceStdenv = { pkgs }: pkgs.clangStdenv;
    };
in pkgs // {
  zlib_ = pkgs.zlib.override { stdenv = pkgs.clangStdenv; };
  }
````

````sh
nix build -L -f nixpkgs-144747-bis.nix zlib
[...]
build flags: -j2 SHELL=/nix/store/razasrvdg7ckplfmvdxv4ia3wbayr94s-bootstrap-tools/bin/bash PREFIX= SHARED_MODE=1
gcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -I. -c -o example.o test/example.c
gcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -c -o adler32.o adler32.c
[...]
````
It builds with gcc where it should use `clangStdenv` and compile with clang.
Whereas `zlib_` builds witg clang as expected...
