From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Thu, 22 Jul 2021 14:07:11 +0000
Message-ID: <130441.c884941655@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-884941655
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like this compiler _is_ a dynamically-linked musl GHC, although it is _not_ the same compiler as `pkgsMusl.haskell.compiler.ghc8104`.

You are right, I got confused a bit and forgot that it is actually possible to natively compile using musl in nixpkgs. This is actually pretty good because it means our issue is not as weird as thought and the `broken` condition also becomes simpler: <https://github.com/NixOS/nixpkgs/pull/130441#discussion_r674821093>

> So it looks like the GHCs used for building `pkgsStatics.haskell.packages.*.hello` and `pkgsMusl.haskellPackages.hello` are both musl-linked GHCs.

Not for `pkgsStatic`:
```
nix-repl> pkgsStatic.buildPackages.ghc == ghc
true
```
> However, I think I understand what you're trying to say. I imagine it is possible for a non-musl-linked GHC to be able to create binaries that _are_ linked to musl. The `libc` that GHC itself is built with shouldn't affect the binaries GHC is able to produce, right?? So, in theory, we should be able to have a normal glibc-linked GHC that is able to produce musl-linked Haskell binaries (or even completely statically-linked Haskell binaries)? Although at least right now, it appears this is not the case.

Yes, this is what happens for `pkgsStatic` at the moment!

It's btw quite easy to check these things at the source in `pkgs/top-level/stage.nix` since `pkgsMusl` and `pkgsStatic` are just reimports of `nixpkgs` with the `*System` args set differently. `pkgsMusl` uses `localSystem` without `crossSystem` if possible (so native compilation):

<https://github.com/NixOS/nixpkgs/blob/3b12024914e75ffc62f1bdeac570b6cd5077baf8/pkgs/top-level/stage.nix#L178-L193>

`pkgsStatic` always uses `crossSystem`:

<https://github.com/NixOS/nixpkgs/blob/3b12024914e75ffc62f1bdeac570b6cd5077baf8/pkgs/top-level/stage.nix#L228-L248>
