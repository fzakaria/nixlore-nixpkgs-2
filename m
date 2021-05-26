From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate Throth for dependency resolution
Date: Wed, 26 May 2021 08:18:30 +0000
Message-ID: <124344.c848568791@nixpkgs.nixlore.dev>
In-Reply-To: <124344@nixpkgs.nixlore.dev>
References: <124344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124344#issuecomment-848568791
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think before investigating Throth, the more important question to ask is if dependency resolution/locking can help us at all in nixpkgs, and if yes, in which stages can it be integrated.
There are a couple of different resolvers out there aside from throth which could be utilized.

I guess we all agree that the current model does not scale and becomes increasingly hard to maintain with each additional package. The fundamental way of python packaging is just not designed for large package sets. The satisfiability problem becomes unsolvable, demanding more and more manual patching. Python packages are meant to be composed in smaller environments on a per project basis. The more we devide from that model, the harder it will become.

Considering that, I agree with @adisbladis. If we want to stop the pain, the reasonable way to go is to reduce the amount of packages which are maintained in the global scope and instead resolve environments on a per package basis.

The problem with that is that these per package environments cannot be pre-computed. For python applications they can, but not for python modules. Even if we put a python module with a perfect lock file in nixpkgs, this module might later be imported in another environment with different constraints, incompatible with the current lock and the resolver would need to be re-run.

Therefore I conclude, that there are basically only two ways we can achieve scalability.
  1. We stop providing python modules in nixpkgs completely and only provide python applications where we can easily pre-compute and lock dependencies
  2. We support also python modules in nixpkgs and provide a dynamic dependency resolution system for users.

I think there are many reasons why we should keep supporting python modules. Some modules are very hard to build, some modules can be built with different optimizations etc.
If we want python modules, we should really think about a dynamic resolver.

I see different ways in which a resolver could be integrated into the ecosystem:

---

#### 1. Use an external tool:
Instead of having fixed derivations, only provide overrides for python modules and onboard a tool like poetry2nix as a nixpkgs wide standard which is capable to resolve environments on a per package basis. For some python packages our overrides would have to support multiple different versions. That doesn't mean we have to support all versions, just a few different ones for some packages that are used a lot. The resolver behind poetry2nix, or whatever tool we use, could be modified to chose only from the package versions which we specifically support with our overrides.

#### 2. Dependency resolution at evaluation time
We could continue to maintain python modules in nixpkgs the way we do it currently, but allow to have multiple versions per package. The dependency specifiers would have to be discoverable for nix. They could be added to each nix expression of each package. When a user wants to compile a python environment, they provide a list of requirements and a nix based resolver would pick the compatible package versions.
The problem with this would be that a resolver written in nix would probaby be very inefficient or very simple or both. An alternative could be to integrate something like [openSUSE/libsolv](https://github.com/openSUSE/libsolv) into nix and make dynamic dependency resolution a native nix feature. But I don't know about the chances of this to happen (soon). An IFD based `libsolv` integration would also be possible.

#### 3. Dependency resolution at build time
I guess this would be the least intrusive to integrate into the current ecosystem. We use pip already for our install Phase in nixpkgs and pip has a resolver. So why don't we just let pip resolve the environment at build time? If a package depends on `cryptography`, we just feed all our versions of cryptography via build inputs and pip will automatically pick the right one at build time. Nix would still need to know which dependencies are required, since we otherwise would need to feed the whole package set into the derivation.

---

I think in the long run, solution (1) would be the best. There is really no neccessity to keep more than the difficult to build python modules in nixpkgs and the ones that can be built in different variations.

Though if we want the smallest possible change that might be doable within the next release cycle, I think option (3.) is doable and already brings a lot of benefits. If we establish a system that allows us to have a few more versions of some libraries in our system, we probably get rid of most of the patching efforts needed right now.
