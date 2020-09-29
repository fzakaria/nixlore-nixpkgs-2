From: "cmcaine" <cmcaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Tue, 29 Sep 2020 16:48:12 +0000
Message-ID: <91930.c700841349@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-700841349
X-GitHub-Login: cmcaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just offering a user perspective:

Julia provides a package manager that provides mostly reproducible (in a practical/scientific reproducibility sense rather than a bit-identical sense) environments easily from manifests. Increasingly, these environments are isolated from the host OS by binary packages for dependencies being served by Julia.

I don't want Nix to manage dependencies that Julia/Pkg.jl can handle for me: Julia already handles those excellently and conveniently. I just want Nix to handle the (usually few) system dependencies.

What I would like as a NixOS user is for Nix to provide me with a working Julia 1.5 derivation that provides: julia, a FHS wrapper or something providing compatible versions of the few things that Julia's binary packages need (just libc, libstdc++, libgfortran; I think. [see BinaryBuilder.jl docs](https://github.com/JuliaPackaging/Yggdrasil/blob/master/RootFS.md)).

When I say "compatible", I mean that these libraries should work with the BinaryBuilder.jl binaries and with the julia binary provided by Nix.

Not all Julia packages are BinaryBuilder-ised yet, so I'd also want an easy way to specify that I want compatible versions of other packages installed (e.g. Qt, cairo, etc). For packages that need python, I don't know if I'd like Julia or Nix to handle installing and managing that. The simplest approach would be to tell Julia to do it (there is pretty good support in Julia for distributing isolated environments of python + packages + dependencies; better than in `pip`, imo).

I don't know how doable any of that is in Nix, just describing what a good outcome would look like to me.
