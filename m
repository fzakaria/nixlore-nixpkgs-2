From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Mon, 19 Jul 2021 02:56:27 +0000
Message-ID: <130441.c882193301@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-882193301
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann 

> AFAIK this is mostly historically baggage.

Ah, this makes sense.  I didn't realize that GHC doesn't like to be reverse-bootstrapped.

-------------------------------------------------------

> pkgsStatic is cross compiled, so the compiler derivation is pkgsStatic.buildPackages.haskell.compiler.ghc8104 which is neither statically linked nor uses musl at all.
>
> Note that these packages are not actually built with the pkgsMusl.haskell.compiler.* GHCs (as explained for pkgsStatic above).

I played around in the repl a little bit to try to confirm this:

```
nix-repl> pkgsStatic.haskell.compiler.integer-simple.ghc8104
error: assertion ((stdenv).targetPlatform == (stdenv).hostPlatform) failed at /home/illabout/git/nixpkgs/pkgs/development/compilers/ghc/8.10.2-binary.nix:15:1

nix-repl> pkgsStatic.buildPackages.haskell.compiler.integer-simple.ghc8104
«derivation /nix/store/7ys2bpnfvgn05pcqq0ma6dy5q2352imk-x86_64-unknown-linux-musl-ghc-8.10.4.drv»

nix-repl> pkgsStatic.haskell.packages.integer-simple.ghc8104.hello.passthru.compiler 
«derivation /nix/store/7ys2bpnfvgn05pcqq0ma6dy5q2352imk-x86_64-unknown-linux-musl-ghc-8.10.4.drv»
```

It looks like this compiler _is_ a dynamically-linked musl GHC, although it is _not_ the same compiler as `pkgsMusl.haskell.compiler.ghc8104`.

```console
$ nix-build /nix/store/7ys2bpnfvgn05pcqq0ma6dy5q2352imk-x86_64-unknown-linux-musl-ghc-8.10.4.drv
/nix/store/bzbb6mrb9k53hcabzdq1rplsabvm78wb-x86_64-unknown-linux-musl-ghc-8.10.4
$ file /nix/store/bzbb6mrb9k53hcabzdq1rplsabvm78wb-x86_64-unknown-linux-musl-ghc-8.10.4/lib/x86_64-unknown-linux-musl-ghc-8.10.4/bin/ghc
/nix/store/bzbb6mrb9k53hcabzdq1rplsabvm78wb-x86_64-unknown-linux-musl-ghc-8.10.4/lib/x86_64-unknown-linux-musl-ghc-8.10.4/bin/ghc: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/mkd3yc1qgkq35xpjy367p4l9zwa11bcn-musl-static-x86_64-unknown-linux-musl-1.2.2/lib/ld-musl-x86_64.so.1, not stripped
$ ldd /nix/store/bzbb6mrb9k53hcabzdq1rplsabvm78wb-x86_64-unknown-linux-musl-ghc-8.10.4/lib/x86_64-unknown-linux-musl-ghc-8.10.4/bin/ghc | grep -i libc
        libc.so => /nix/store/mkd3yc1qgkq35xpjy367p4l9zwa11bcn-musl-static-x86_64-unknown-linux-musl-1.2.2/lib/libc.so
```

For `pkgsMusl`:

```
nix-repl> pkgsMusl.haskell.compiler.ghc8104
«derivation /nix/store/313pagmnlqd7jw86jv5vccld7nwh4xws-ghc-8.10.4.drv»

nix-repl> pkgsMusl.buildPackages.haskell.compiler.ghc8104
«derivation /nix/store/313pagmnlqd7jw86jv5vccld7nwh4xws-ghc-8.10.4.drv»

nix-repl> pkgsMusl.haskellPackages.hello.passthru.compiler
«derivation /nix/store/313pagmnlqd7jw86jv5vccld7nwh4xws-ghc-8.10.4.drv»
```

It appears that both `pkgsMusl.haskell.compiler.ghc8104` and `pkgsMusl.buildPackages.haskell.compiler.ghc8104` are the same, and this is a musl-linked GHC:

```console
$ nix-build /nix/store/313pagmnlqd7jw86jv5vccld7nwh4xws-ghc-8.10.4.drv
/nix/store/g42rbg25ify95a1k0057s3s3rkrxhaqz-ghc-8.10.4
$ file /nix/store/g42rbg25ify95a1k0057s3s3rkrxhaqz-ghc-8.10.4/lib/ghc-8.10.4/bin/ghc
/nix/store/g42rbg25ify95a1k0057s3s3rkrxhaqz-ghc-8.10.4/lib/ghc-8.10.4/bin/ghc: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/pqnpr7frjq2d28yalzy9di409ph1gnim-musl-1.2.2/lib/ld-musl-x86_64.so.1, not stripped
$ ldd /nix/store/g42rbg25ify95a1k0057s3s3rkrxhaqz-ghc-8.10.4/lib/ghc-8.10.4/bin/ghc | grep -i libc
        libc.so => /nix/store/pqnpr7frjq2d28yalzy9di409ph1gnim-musl-1.2.2/lib/libc.so (0x00007f58ccb9d000)
```

----------------------------------------------------------

So it looks like the GHCs used for building `pkgsStatics.haskell.packages.*.hello` and `pkgsMusl.haskellPackages.hello` are both musl-linked GHCs.

However, I think I understand what you're trying to say.  I imagine it is possible for a non-musl-linked GHC to be able to create binaries that _are_ linked to musl.  The `libc` that GHC itself is built with shouldn't affect the binaries GHC is able to produce, right??  So, in theory, we should be able to have a normal glibc-linked GHC that is able to produce musl-linked Haskell binaries (or even completely statically-linked Haskell binaries)?  Although at least right now, it appears this is not the case.

(As you probably can tell, I don't know anything about cross-compilation, so I'm definitely in over my head here.  My original goal with this PR was just to get rid of the broken `pkgsMusl.haskell.compiler.integer-simple` lines from the build report in https://github.com/NixOS/nixpkgs/pull/130424#issuecomment-881982171, but I fear I've bitten off more than I can chew.)
