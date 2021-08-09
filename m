From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-add ghcjs
Date: Mon, 09 Aug 2021 18:41:42 +0000
Message-ID: <133271.c895451918@nixpkgs.nixlore.dev>
In-Reply-To: <133271@nixpkgs.nixlore.dev>
References: <133271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133271#issuecomment-895451918
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinks @lierdakil. The problem I'm currently stuck on (see below) seems specific to how nixpkgs works, but I will keep those links in mind. Do you have any context behind the hkm/nix-ghc-8.10 branch? Do you know what problem it's solving?

Current status: I'm trying to figure out how to pass the right version of `optparse-applicative` to ghcjs. My WIP is at https://github.com/falsifian/nixpkgs/commit/d1f0f0a605aba0c0ed991a06f2e7fe32443d1f2d , and I am getting the following error when I run `nix-build -A haskell.compiler.ghcjs`:
```
building
Preprocessing executable 'private-ghcjs-unlit' for ghcjs-8.10.5..
Building executable 'private-ghcjs-unlit' for ghcjs-8.10.5..
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning
: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/crt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
Preprocessing test suite 'test' for ghcjs-8.10.5..
Building test suite 'test' for ghcjs-8.10.5..
[1 of 4] Compiling Server           ( test/Server.hs, dist/build/test/test-tmp/Server.o )
[2 of 4] Compiling Types            ( test/Types.hs, dist/build/test/test-tmp/Ty
pes.o )
[3 of 4] Compiling Client           ( test/Client.hs, dist/build/test/test-tmp/C
lient.o )
[4 of 4] Compiling Main             ( test/TestRunner.hs, dist/build/test/test-t
mp/Main.o )

test/TestRunner.hs:88:16: error:
    • The constructor ‘ShowHelpText’ should have 1 argument, but has been given 
none
    • In the pattern: ShowHelpText
      In an equation for ‘showParseError’:
          showParseError ShowHelpText = "help!"
   |
88 | showParseError ShowHelpText           = "help!"
   |                ^^^^^^^^^^^^

builder for '/nix/store/kd0s5akm6w6sn3x4f6g79imy2dqck0jd-ghcjs-8.10.5.drv' faile
d with exit code 1
cannot build derivation '/nix/store/61chv2xyfslca66770clrpfc953mgzlq-ghcjs-8.10.
5.drv': 1 dependencies couldn't be built 
error: build of '/nix/store/61chv2xyfslca66770clrpfc953mgzlq-ghcjs-8.10.5.drv' f
ailed
```
(Full output is at https://clbin.com/hTkAy.) Looking at the `optparse-applicative` docs, it looks like the `ShowHelpText` gained an argument at version `0.16`, which explains the `< 0.16` requirement in `ghcjs.cabal`.

I tried overriding the `optparse-applicative` version by adding
```
  ghcjs = super.ghcjs.override {
    base16-bytestring = super.base16-bytestring_0_1_1_7;
    optparse-applicative = super.optparse-applicative_0_15_1_0;
  };
```
in `dep-overrides.nix` (as seen in my WIP commit), but the error still appears. Honestly the above syntax is mostly guess-work: I don't really understand the bootstrap process for building ghcjs. One thing I noticed, though, is that if I remove the `doJailbreak` around `ghcjs` in `common-overrides.nix`, I get errors saying various packages like `optparse-applicative` don't have the right version. Inserting the above snippet silences the error about `optparse-applicative`, so it's doing *something*.

Maybe someone who understands how all this works can point out how to properly override optparse-applicative.
