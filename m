From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sun, 19 Sep 2021 10:47:04 +0000
Message-ID: <130441.c922452843@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922452843
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the latest Hydra evaluation for #129606, we can see what is not working for GHC musl integer-simple:
> 
> https://hydra.nixos.org/eval/1686753?filter=integer-simple&compare=1686725

Retaining here the actual error message from the [build log](https://nix-cache.s3.amazonaws.com/log/2pw71n3jh91mhwrhsxmv86sqlrzvz4mm-ghc-8.10.4.drv) in case Hydra cleans that up in the future:

```
[292 of 293] Compiling Distribution.Simple ( libraries/Cabal/Cabal/Distribution/Simple.hs, bootstrapping/Distribution/Simple.o )
[293 of 293] Compiling Main             ( utils/ghc-cabal/Main.hs, bootstrapping/Main.o )
Linking utils/ghc-cabal/dist/build/tmp/ghc-cabal ...
/nix/store/8i49006sm0m9d0kri4i4hg7yndn1646b-binutils-2.35.1/bin/ld: cannot find -lgmp
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
utils/genprimopcode/ghc.mk:19: utils/genprimopcode/dist/package-data.mk: No such file or directory
make[1]: *** [utils/ghc-cabal/ghc.mk:58: utils/ghc-cabal/dist/build/tmp/ghc-cabal] Error 1
make: *** [Makefile:124: all] Error 2
```

That is, the `pkgsMusl.haskell.compiler.integer-simple.ghc8104` fails to build, very early:

The first thing that gets built is the `Cabal` library, and that one's binary `ghc-cabal` fails to link, with error `ld: cannot find -lgmp`.

So the situation is that we're building an `integer-simple`-GHC, using an `integer-gmp`-GHC.

During that build, a bootstrapping `Cabal` build is done, and that one needs `gmp` (the `integer-simple`-Cabal is built only later). The bootstrap-Cabal is compiled by the GHC passed into the nixpkgs derivation (so probably `pkgsMusl.haskell.compiler.ghc8102BinaryMinimal`, see [here](https://github.com/NixOS/nixpkgs/blob/a54d2e72e282f2bc68c49f82c735cf664244ec75/pkgs/top-level/haskell-packages.nix#L93-L94)).

And that `ghc8102BinaryMinimal` GHC HQ musl bindist cannot do an `-lgmp` link, unless `gmp` is put into `buildInputs` of the build in which it is used (that is, e.g. in `pkgsMusl.haskell.compiler.integer-simple.ghc8104`, where the new draft PR #138429 puts it).

---

(Background interlude: GHC HQ could choose to build their musl compiler bindist [our `pkgsMusl.haskell.compiler.ghc8102BinaryMinimal`] with `integer-gmp`, or `integer-simple`. Both are valid options. And GHC switched that recently from GMP to `integer-simple` in the middle of the 8.10 series with [PR "Use --integer-simple in 8.10 ci builds for alpine"](https://gitlab.haskell.org/ghc/ghc/-/merge_requests/5925), and plans to do the same for the 9.* series with ticket "[Add native BIGNUM_BACKED release jobs for alpine on 9.0 and 9.2](https://gitlab.haskell.org/ghc/ghc/-/issues/20059)" is about switching from one to another.)

From here, there are 2 alternative hypotheses:

1. The `pkgsMusl.haskell.compiler.ghc8102BinaryMinimal` is compiled with `gmp`, thus producing outputs that need `gmp`. If so, the hypothesis is that it correctly passes `-lgmp` to the linker (we observe that), but `-L/path/to/gmp/lib` is not passed to the linker.
  * The lack of `-L` flags could be either because GHC itself does something wrong, or because the nix packaging of that binary compiler is wrong.
2. The `pkgsMusl.haskell.compiler.ghc8102BinaryMinimal` is compiled with `integer-simple`. In that case neither it, nor the `pkgsMusl.haskell.compiler.integer-simple.ghc8104` build system have anything to do with `gmp`, so here the hypothesis would be that something incorrectly adds the `-lgmp` flag.

Both hypotheses are consistent with the fact that PR #138429 fixes the build, probably because putting `gmp` into `buildInputs` makes `-L/path/to/gmp` happen via some mechanism.

To check which hypothesis to follow, let's check whether the GHC HQ musl bindist is linked against `gmp` or not:

```
$ NIX_PATH=nixpkgs=. nix-build --no-out-link -A pkgsMusl.haskell.compiler.ghc8102BinaryMinimal
/nix/store/46gsa77gx5vxk3lija8y3s54mgn5gx86-ghc-8.10.2-binary

$ ldd /nix/store/46gsa77gx5vxk3lija8y3s54mgn5gx86-ghc-8.10.2-binary/lib/ghc-8.10.2/bin/ghc | grep gmp
	libHSinteger-gmp-1.0.3.0-ghc8.10.2.so => /nix/store/46gsa77gx5vxk3lija8y3s54mgn5gx86-ghc-8.10.2-binary/lib/ghc-8.10.2/bin/../lib/x86_64-linux-ghc-8.10.2/libHSinteger-gmp-1.0.3.0-ghc8.10.2.so (0x00007f21012d8000)
	libgmp.so.10 => /nix/store/r4fnrxfbn9z7lpd359ij1r9wl2ccqdwq-gmp-6.2.1/lib/libgmp.so.10 (0x00007f2100b4b000)

# Alternatively:
$ cat /nix/store/46gsa77gx5vxk3lija8y3s54mgn5gx86-ghc-8.10.2-binary/lib/ghc-8.10.2/lib/settings | grep -i gmp
,("integer library", "integer-gmp")
```

Yes, it is.

So we are in hypothesis 1.

Thus I think we should investigate:

* Is it true as suspected that ghc passes `-lgmp` but not `-L/path/to/gmp/lib`?
  * This could be confirmed with `strace`.
* Given that `pkgsMusl.haskell.compiler.ghc8102BinaryMinimal` is a `gmp`-GHC, it _should_ should remember which `/path/to/gmp/lib` it was configured with, and pass it as `-L`. But maybe it remembers that as some `/usr/lib/gmp` because it was built on Alpine by GHC HQ, and the nix-packaging of that binary compiler does not ensure that that is changed to the nix location of `gmp`.
  * In that case, the `pkgsMusl.haskell.compiler.ghc8102BinaryMinimal` derivation probably has to be fixed.

---

Doing a bit of that investigation myself here:

```
$ cat $(NIX_PATH=nixpkgs=. nix-build --no-out-link -A pkgsMusl.haskell.compiler.ghc8102BinaryMinimal)/lib/ghc-8.10.2/lib/package.conf.d/integer-gmp-1.0.3.0.conf
name:                 integer-gmp
version:              1.0.3.0
...
extra-libraries:      gmp
include-dirs:
    ${pkgroot}/../lib/x86_64-linux-ghc-8.10.2/integer-gmp-1.0.3.0/include
...
```

`extra-libraries` will make that `-lgmp` is passed. But there's nothing in there that'll ensure that `-L` flags are passed, and no  `/path/to/gmp/lib` seems recorded anywhere by GHC itself.

On the nix side:

```
$ grep -R gmp $(NIX_PATH=nixpkgs=. nix-build --no-out-link -A pkgsMusl.haskell.compiler.ghc8102BinaryMinimal)
...
/nix/store/46gsa77gx5vxk3lija8y3s54mgn5gx86-ghc-8.10.2-binary/nix-support/propagated-build-inputs:/nix/store/yifn7mx0g40zzarb33fk6ms7s4s4krdr-gmp-6.2.1-dev 

$ cat /nix/store/yifn7mx0g40zzarb33fk6ms7s4s4krdr-gmp-6.2.1-dev/lib/pkgconfig/gmp.pc
....
libdir=/nix/store/r4fnrxfbn9z7lpd359ij1r9wl2ccqdwq-gmp-6.2.1/lib
...
Libs: -L${libdir} -lgmp
```

It looks like nix puts `gmp.dev` into `propagated-build-inputs`, which includes a `pkg-config` `.pc` file. But GHC does not use `pkg-config` for finding libraries (we have `extra-libraries`: gmp` above, which translates directly to `-lgmp`).

The `propagated-build-inputs` exists because we have for `8.10.2-binary.nix`:

```
  propagatedBuildInputs = ...
    ++ lib.optionals stdenv.hostPlatform.isMusl [ gmp ]; # musl bindist needs this
```

It has a handy comment on top (apparently I wrote it [here](https://github.com/NixOS/nixpkgs/commit/da1cf8cb90c6675356106905422bbbe767261e9b#diff-4231fe50e849f10a1985c2b4ca943797ac59ee7ce97634563452e2c790646352R140)):

https://github.com/NixOS/nixpkgs/blob/28f28c295878885f2980651d6f5391d04fcbecba/pkgs/development/compilers/ghc/8.10.2-binary.nix#L146-L157

The mentioned note `[musl bindists have no .buildinfo]` says:

https://github.com/NixOS/nixpkgs/blob/28f28c295878885f2980651d6f5391d04fcbecba/pkgs/development/compilers/ghc/8.10.2-binary.nix#L217-L223

`musl bindists do not contain them` seems critical here. This explains the

> no  `/path/to/gmp/lib` seems recorded anywhere by GHC itself

I remarked further up.

Following the [linked ticket](https://gitlab.haskell.org/ghc/ghc/-/issues/20073#note_363231), I pointed out

> The musl bindist also does not have any .buildinfo files, so in nixpkgs we cannot patch `integer-gmp.buildinfo` to tell it where the paths are.

**So that's probably the root cause of this problem.**

It looks like GHC HQ did not intend to make the musl bindists with `gmp`-enabled, but accidentally did (and lacking said `-L` paths). The [linked fix](https://gitlab.haskell.org/ghc/ghc/-/issues/20073#note_363615) is not to add the `-L` paths / fix the `.buildinfo` files, but instead to switch the GHC musl bindist to not use `gmp` at all. [According to Gitlab](https://gitlab.haskell.org/ghc/ghc/-/commit/8306501020cd66f683ad9c215fa8e16c2d62357d) (and [PR](https://gitlab.haskell.org/ghc/ghc/-/merge_requests/5925)), that change is in `ghc-8.10.6-release` and onwards, but nixpkgs uses the older version `ghc8102BinaryMinimal`.

## Summary

* The GHC HQ 8.10.2 musl bindist is built gmp-enabled and passes `-lgmp`, but incorrectly has no `.buildinfo` to remember the `-L/path/to/gmp` path.
  * That problem doesn't exist for non-musl builds because the non-musl GHC HQ bindists have the `.buildinfo`, so there nixpkgs [`sed` to override them](https://github.com/NixOS/nixpkgs/blob/28f28c295878885f2980651d6f5391d04fcbecba/pkgs/development/compilers/ghc/8.10.2-binary.nix#L217-L223) has the intended effect of giving the correct `-L/path/to/gmp` as `${gmp.out}/lib`.
* My [`propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isMusl [ gmp ]; # musl bindist needs this`](https://github.com/NixOS/nixpkgs/blob/28f28c295878885f2980651d6f5391d04fcbecba/pkgs/development/compilers/ghc/8.10.2-binary.nix#L146-L157) doesn't seem to do too much.
  * Maybe this needs to be `gmp.out` instead of `gmp`, so that not only `gmp-dev` shown above is propagated?
    * Edit: No, [doesn't help](https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922459988).
  * We need to check if it provides any benefit at all. It probably did _something_ given that I added it, but it is also possible that I added it purely because it was logically correct based on the insight of the above tickets, and didn't notice that I should have used `gmp.out` instead of `gmp` because the latter only includes development libraries. Somebody has to try making that change.
    * Edit: It does make a difference (my [comment below](https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922459988)) -- it fixes other packages, but unclear why not the GHC build.
* When we switch from `ghc8102BinaryMinimal` to `ghc8107BinaryMinimal`, probably the whole situation will change, because the latter will have nothing to do with `gmp`. So that should fix the `pkgsMusl.haskell.compiler.integer-simple` builds, but might break the `pkgsMusl` non-`integer-simple` builds.

Phew. This message got longer than I originally planned.
