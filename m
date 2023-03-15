From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: Fix performance problem on darwin
Date: Wed, 15 Mar 2023 11:40:47 +0000
Message-ID: <220017.c1469850376@nixpkgs.nixlore.dev>
In-Reply-To: <220017@nixpkgs.nixlore.dev>
References: <220017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220017#issuecomment-1469850376
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Torch with mkl by using LD_LIBRARY_PATH

I would assume torch links bits of MKL statically, and there are probably more differences

> I wonder if nixpkgs can also redistribute mkl and make using torch a better experience

~~Wouldn't that be just awesome~~ This has been a recurring subject. What's available right now is community-run binary caches (cf. cachix instructions):
- https://github.com/numtide/nixpkgs-unfree
- https://github.com/Nix-QChem/NixOS-QChem
- https://nixos.wiki/wiki/CUDA

> Yes, mkl is unfree, but redistribution is allowed

Yes... One (but not sole) nit pick issue with redistribution is that we use patchelf which, technically, modifies the binaries.
What that means is that someone has to do the lawyer's work and the foundation has to take a risk before we get an official unfree binary cache. For that, in turn, to happen we have to overcome a certain inertia. I do agree that an unfree cache is worth investment, and that lack of one is a hindrance to the project's wider acceptance

For what people say about this cf. e.g. https://discourse.nixos.org/t/petition-to-build-and-cache-unfree-packages-on-cache-nixos-org/17440
