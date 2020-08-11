From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Tue, 11 Aug 2020 10:07:25 +0000
Message-ID: <91930.c671855974@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-671855974
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you ever encountered a real bug with a mismatched version of a dependency with a specific version specified in a package's `setup.py`?

Frequently. Especially with Scipy, matplotlib, bokeh, sklearn, tensorflow, pytorch, etc...

> If you've ever felt there's a certain python package of a certain version missing, have you considered contributing it? Even if not, was it too hard to override it?

Often, nixpkgs used to have it until it was updated. Except in very rare circumstances, we do not keep more than one version of a python package around. I have no interest wasting time working around bugs that authors tried to spare me by specifying precise versions. It seems a sort of cognitive dissonance in our next community that we all care so deeply about reproducible builds, but for convenience often disregard the officially supported dependencies. As a result, there are often subtle bugs in software on NixOS that do not appear on other platforms. (Eg x11vnc crashes, shared memory problems, etc).
 
> > But until Nixpkgs supports multiple versions across the board
> 
> What do you mean "across the board"?

Nix supports crazy high specificity in versioning, well we past semantic versioning down the the bit in many cases. And yet in nixpkgs, by convention, we remove the old version anytime we update. It’s understandable that Hydra cannot build everything, but it’s always bothered me that I have to pin nixpkgs if I want a build to stay functional over 1+ years.

> It's not a question of whether Nix brings an advantage or not, it's a question of whether there are any Julia packages that are built at other distros imperatively with a `Pkg.add()`, and this produces (or even worse, downloads) shared objects or executables into `~/.julia` (not in `/nix/store`), **linked** to Julia or other Nix deps that _do_ reside in `/nix/store`. If the answer is yes, than every Nix user will experience breakage after Julia is updated in his `/nix/store` - not necessarily if it's a version bump of Julia, it could be a mere rebuild of Julia by hydra.

Pkg.add is *mostly* declarative. Of course, Julia is constantly re-compiling code, and until there is true support for precompilation, I don’t see how it’s possible to use nix store. 

This is due to multiple dispatch. Suppose I wrote a library to do an efficient k-nearest-neighbor query using some fancy free structure. Perhaps the core algorithms simply require a `distance(a,b)` function for your types. When you write this new function, Julia has to compile all the code in the k-nearest neighbor library for this new type. Thus, it is not possible right now to compile a package on its own as the core pattern in Julia involves extending the function of other packages via multiple dispatch. You can only compile a package in context of the code that is running. Therefore, the Nix store approach is not appropriate. See  https://hub.packtpub.com/julia-co-creator-jeff-bezanson-on-whats-wrong-with-julialang-and-how-to-tackle-issues-like-modularity-and-extension/
