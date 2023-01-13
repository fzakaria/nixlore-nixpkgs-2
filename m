From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_10-bin, julia_16-bin: add x86_64-darwin support
Date: Fri, 13 Jan 2023 23:18:35 +0000
Message-ID: <123394.c1382577794@nixpkgs.nixlore.dev>
In-Reply-To: <123394@nixpkgs.nixlore.dev>
References: <123394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123394#issuecomment-1382577794
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be interested in taking this on, but would like to suggest a new approach. 

TL:DR; What if we didn't try to shoehorn in dependencies from nixpkgs, and just used BinaryBuilder as intended?

I read through the linked discourse threads, and it seems one of the main issues here is that Julia already uses its own tool for portable, reproducible builds called BinaryBuilder.
It is explicitly disabled by the 1.8.nix file, and the 1.5.nix file even turns on SYSTEM library flags for most if not all of the dependencies. Interfering this deeply with Julia's build system is a recipe for disaster. And indeed:

> I’ve have spent many hours trying to get Julia to build from source on nixos. It’s a rabbit hole. Don’t go down it if you can avoid it.
> *- @samuela*

But do we really need to skip BinaryBuilder? @ninjin doesn't seem to think so:

> Building Julia on NixOS is a piece of cake if you allow yourself to use [BinaryBuilder](https://docs.binarybuilder.org/latest/index.html) rather than try to build everything from source. Just grab [my Julia fork with patches for NixOS](https://git.sr.ht/~ninjin/julia-nix) and rebase it onto the latest Julia master and you should be good to go.

After cloning that and [adding just three more lines](https://github.com/iFreilicht/julia-nix/commit/059e2c43e80686d02fbe6cd09c7980722e71b212),  I successfully built and tested the whole package in a pure nix shell as the readme describes on my darwin-aarch64 machine.

Of course, there's now the question of reproducibility, as BinaryBuilder downloads its dependencies from https://cache.julialang.org during the build step. But this shouldn't be too much of an issue. Some of these dependencies are checksummed, most are pinned to a version. As this step is done in the very beginning and can be invoked separately with `make julia-deps`, we could just make that a separate fixed-output derivation, let BinaryBuilder prepare all the dependencies julia expects and then build julia from those dependencies in a pure, reproducible derivation.

I mainly used this post as a brain-dump and will try to see if I can actually implement this with my limited knowledge of nix, but if anyone has feedback, I'd be happy to hear it.

Maybe I missed something very important here?
