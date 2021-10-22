From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Fri, 22 Oct 2021 04:18:24 +0000
Message-ID: <142301.c949273891@nixpkgs.nixlore.dev>
In-Reply-To: <142301@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#issuecomment-949273891
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Now that the dependencies failing errors also pop up, argon2_cffi is failing: `armv6l-unknown-linux-gnueabihf-gcc: error: unrecognized command-line option ‘-msse2’`
> > >
> > >
> > > I wrote a patch to not build with that flag when cross-compiling, but now it's failing with this:
> > > ```
> > > > extras/libargon2/src/blake2/blamka-round-opt.h:23:10: fatal error: emmintrin.h: No such file or directory
> > >        >    23 | #include <emmintrin.h>
> > >        >       |          ^~~~~~~~~~~~~
> > > ```
> > >
> > >
> > >
> > >
> > >
> > >
> > >
> > >
> > >
> > >
> > >
> > > I'm pretty clueless, anyone got an idea?
> >
> >
> > this is useful for finding out what package a file is in [bennofs/nix-index](https://github.com/bennofs/nix-index)
>
> I've tried, even after compiling `cmake` from scratch, and trying various packaging it still fails with that

i cant repro that with either `nix build ".#pkgsCross.aarch64-multiplatform.python3Packages.argon2_cffi"` or `nix build ".#pkgsCross.raspberryPi.python3Packages.argon2_cffi"`

i just get `python3.9-argon2_cffi> ModuleNotFoundError: No module named '_cffi_backend'`
@commit 2167c1b1148b854da4bc9111b8b9148b64b9ee45
