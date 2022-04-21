From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run test with raw-strings-qq - GHC 8.10.7, nixpkgs unstable
Date: Thu, 21 Apr 2022 02:47:18 +0000
Message-ID: <169332.c1104650545@nixpkgs.nixlore.dev>
In-Reply-To: <169332@nixpkgs.nixlore.dev>
References: <169332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169332#issuecomment-1104650545
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this.

I changed the `shell.nix` to the following:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

mkShell {
  nativeBuildInputs = [
    haskell.compiler.ghc8107
    cabal-install
  ];
}
```
I got into this shell with `pkgs` at 1a763b8465ad9aca80869792d8a5abac2c4f6373.

I cloned https://git.sr.ht/~samhh/nix-qq-repro and ran `cabal build`.  It failed with the following output:
```console
$ cabal build
Resolving dependencies...
Build profile: -w ghc-8.10.7 -O1
In order, the following will be built (use -v for more details):
 - clock-0.8.3 (lib) (requires build)
 - raw-strings-qq-1.1 (lib) (requires build)
 - hspec-core-2.9.4 (lib) (requires build)
 - hspec-2.9.4 (lib) (requires build)
 - repro-0.0.0 (test:test) (first run)
Starting     raw-strings-qq-1.1 (lib)
...
Installing   hspec-2.9.4 (lib)
Completed    hspec-2.9.4 (lib)
Configuring test suite 'test' for repro-0.0.0..
Preprocessing test suite 'test' for repro-0.0.0..
Building test suite 'test' for repro-0.0.0..
[1 of 1] Compiling Main             ( test/Spec.hs, /home/illabout/temp/nix-qq-repro/dist-newstyle/build/x86_64-linux/ghc-8.10.7/repro-0.0.0/t/test/build/test/test-tmp/Main.o, /home/illabout/temp/nix-qq-repro/dist-newstyle/build/x86_64-linux/ghc-8.10.7/repro-0.0.0/t/test/build/test/test-tmp/Main.dyn_o )
<command line>: /nix/store/z56jcx3j1gfyk4sv7g8iaan0ssbdkhz1-glibc-2.33-56/lib/libpthread.so.0: undefined symbol: __libc_siglongjmp, version GLIBC_PRIVATE
```
I've also tested this with the latest 21.11 (which is currently 9887f024766aa2770), and the above _does_ work fine.

Also, if I create a development environment using `callCabal2nix` on current `master` (again at 1a763b8465ad9aca8), building seems to work fine:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

mkShell {
  inputsFrom = [
    (haskell.packages.ghc8107.callCabal2nix "repro" ./. {}).env
  ];
  nativeBuildInputs = [
    cabal-install
  ];
}
```
Building:
```console
$ cabal build
Warning: The package list for 'hackage.haskell.org' is 37 days old.
Run 'cabal update' to get the latest list of available packages.
Resolving dependencies...
Build profile: -w ghc-8.10.7 -O1
In order, the following will be built (use -v for more details):
 - repro-0.0.0 (test:test) (first run)
Configuring test suite 'test' for repro-0.0.0..
Preprocessing test suite 'test' for repro-0.0.0..
Building test suite 'test' for repro-0.0.0..
[1 of 1] Compiling Main             ( test/Spec.hs, /home/illabout/temp/nix-qq-repro/dist-newstyle/build/x86_64-linux/ghc-8.10.7/repro-0.0.0/t/test/build/test/test-tmp/Main.o, /home/illabout/temp/nix-qq-repro/dist-newstyle/build/x86_64-linux/ghc-8.10.7/repro-0.0.0/t/test/build/test/test-tmp/Main.dyn_o )
Linking /home/illabout/temp/nix-qq-repro/dist-newstyle/build/x86_64-linux/ghc-8.10.7/repro-0.0.0/t/test/build/test/test ...
```
@sternenseemann Have any ideas on what could be going on here?

@samhh Also, if you wanted to bisect to figure out exactly when this stopped working, that would probably be helpful.
