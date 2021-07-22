From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Thu, 22 Jul 2021 14:53:20 +0000
Message-ID: <130441.c884977390@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-884977390
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `libc` that GHC itself is built with shouldn't affect the binaries GHC is able to produce, right?? So, in theory, we should be able to have a normal glibc-linked GHC that is able to produce musl-linked Haskell binaries (or even completely statically-linked Haskell binaries)?

For _native_ (non-cross) compilation as `pkgsMusl` does it, I am not sure if that is actually possible.

GHC installs not only the compiler, but also static libraries of its dependencies (say, `libHSbytestring.a` for `bytestring`). These are built using libc header files, so ABI information like `struct` field layout can make it in. If, say `libHSbytestring.a` was built against `glibc`'s struct layout, you cannot then link that `libHSbytestring.a` into an executable with `musl`'s `libc.a`; you may get segfaults if an ABI incompatibility is hit.

At leat that's my _current_ understanding; maybe @bgamari or @angerman can state whether it's really on point.

For cross-compilation like `pkgsStatic` does it, that doesn't happen, because it strictly separates the `.a` for the build and host platforms, and you'd never link them together. While that gives cross more flexibility (e.g. also being able to actually to cross-compile to a different platform) it's also way more complex than just swapping the libc, and less things work ouf of the box in cross (which is why I use `pkgsMusl` for `static-haskell-nix`).
