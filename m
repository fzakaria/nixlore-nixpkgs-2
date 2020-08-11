From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Tue, 11 Aug 2020 07:00:28 +0000
Message-ID: <91930.c671767112@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-671767112
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Julia’s Pkg.jl does a pretty great job, and uses a solver to properly resolve dependency versions based on constraints

We'd probably need to put this information in our attribute sets, just like our Python packages know what deps they need.

> I constantly run into problems due to nixpkgs ignoring version constraints

Hmm that's a bit surprising to hear as the Python ecosystem seems most well organized. Have you ever encountered a real bug with a mismatched version of a dependency with a specific version specified in a package's `setup.py`? IIRC `python setup.py` fails if a `==` version is used and it's not exactly what's available. If you've ever felt there's a certain python package of a certain version missing, have you considered contributing it? Even if not, was it too hard to override it?

> But until Nixpkgs supports multiple versions across the board

What do you mean "across the board"?

> and has a solver baked

That might be much more harder then it sounds, due to the constraints of Nix it self when being evaluated everytime you run `nix-build` and friends, see https://discourse.nixos.org/t/creating-vendor-directories-directly-in-srcs-of-go-and-rust-packages-so-fixed-output-derivations-wont-be-needed/7367

> I’m honestly not sure Nix brings enough advantages to bail on Pkg.jl.

It's not a question of whether Nix brings an advantage or not, it's a question of whether there are any Julia packages that are built at other distros imperatively with a `Pkg.add()`, and this produces (or even worse, downloads) shared objects or executables into `~/.julia` (not in `/nix/store`), **linked** to Julia or other Nix deps that _do_ reside in `/nix/store`. If the answer is yes, than every Nix user will experience breakage after Julia is updated in his `/nix/store` - not necessarily if it's a version bump of Julia, it could be a mere rebuild of Julia by hydra.

> I think the approach done by poetry2nix and Mach-nix are the way to go for Julia packages + nix

Yea Mach-nix is an awesome idea well implemented (@DavHau thanks for the inspiration :heart:). I've also reached a similar conclusion at [that discourse thread](https://discourse.nixos.org/t/creating-vendor-directories-directly-in-srcs-of-go-and-rust-packages-so-fixed-output-derivations-wont-be-needed/7367/17?u=doronbehar).

However, this is my opinion for Rust and Go, and I tend to think that for a small ecosystem like Julia, perhaps it'll be too much - it shouldn't be that hard to manage all of these pacakges like Python is managed in Nixpkgs.
