From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: our gcc-unwrapped expression is illegible
Date: Sat, 08 Jul 2023 20:17:59 +0000
Message-ID: <242336.c1627481698@nixpkgs.nixlore.dev>
In-Reply-To: <242336@nixpkgs.nixlore.dev>
References: <242336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242336#issuecomment-1627481698
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### The Compiler

In his blog, @trofi mentions the enormous distance between what we have right now, and the "ideal situation" of `./configure && make && make install`.  I don't think we can quite make it to that point but we can get very close -- it should be possible to reduce our builder to nothing more than the equivalent of:

```
env $configureVars ./configure $configureFlags && \
make $makeFlags $makeTargets && \
make install
```

The lists of flags and variables (`configureVars`, `configureFlags`, `makeFlags`, `makeTargets`) will always exist, but you can always find out exactly what they are with:

```
nix show-derivation $(nix-instantiate gcc) | grep configureFlags
```

Note that you can do the above with zero builds.  Those lists should be defined by a simple (but probably quite long) chain of `++ lib.optionals` with simple conditions (like `targetPlatform.hasSharedLibraries`), looking something like:

```
   # ...
   ] ++ lib.optionals (some-condition) [
     "--with-some-flag"
   ] ++ lib.optionals (another-condition) [
     "--enable-another-flag"
   # ...
```

Specifically, I think we need to:

1. Stop using a custom `builder.sh`.  I have [a PR](https://github.com/NixOS/nixpkgs/pull/237856#issuecomment-1616235986) working towards this.
   - Once this happens the rest of the changes will be much less painful, because right now changing even a single bit in `builder.sh` triggers a rebuild of `stdenv`, even if you're just refactoring some condition into an equivalent expression.  All this stuff has to go through `staging` as a result of that.
3. Stop using conditionals in bash code (`if..then..fi`, `case..esac`).  Conditionals should be lifted into Nix code like the example above.
4. Stop passing environment variables from Nix to the builder, except the standard ones (`configureFlags`, `makeTargets`, etc) defined by the standard builder.
5. Stop using `nix-support/*-flags` to pass things to the gcc expression.  This stuff should be passed as Nix variables.


#### The Target Libraries

@trofi, one thing you called attention to in particular is the way we set `-dynamic-linker=` in `extraLDFlags` (which turns into `EXTRA_LD_FLAGS_FOR_TARGET`).  IMHO stuff like this which is Nix-specific probably belongs in the `cc-wrapper`.  Unfortunately the gcc repo is this big monolithic pile of stuff containing both a compiler and a ton of libraries... so in order to set those flags on the target libraries via `cc-wrapper` we would need to either:

1. Build the target libraries as separate expressions.  I started working on this (just for `libgcc` -- not the other target libraries) but it's extremely invasive.
   - @Ericson2314 told me about Exherbo Linux,    which builds some of the target libraries separately, but it's quite    high-maintenance... here's [what they do for `libgcc`](https://github.com/xeneloid/Arbor/blob/9aa107574cf789b6bde72d4b1d1543c8df05030d/packages/sys-libs/libgcc/libgcc.exlib#L111-L168).  Since the gcc    build scripts aren't designed for this they have to continually tweak and    tune those `edo` and `emake` lines with each release.  I still don't understand what that magic list of `make` targets `config.h libgcc.mvars tconfig.h tm.h options.h insn-constants.h insn-modes.h gcov-iov.h` does.  For `libgcc` this *might* be worth it since it would break the `gcc->glibc->libgcc->gcc` circular dependency cycle, but doing it for all of the dozen-ish target libraries... I don't know if we can sustain the maintenance burden there.

2. Trick `gcc` into using `cc-wrapper` when compiling its own target libraries.  This too is tricky, since we don't build `cc-wrapper` until after `gcc` is done building (that could be changed, however -- `cc-wrapper` could become an additional output of the `gcc` derivation).

I don't really like either of those options but I can't think of any others.  Any ideas?
