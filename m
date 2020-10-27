From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build and cache cross-compile toolchains in cache.nixos.org
Date: Tue, 27 Oct 2020 03:28:46 +0000
Message-ID: <101814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101814
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

More of a feature request. I use nix-shell for development on a project that uses MinGW to cross-compile from linux to windows. To get this toolchain, my shell.nix references `pkgsCross.mingwW64.buildPackages.gcc` and `pkgsCross.mingw32.buildPackages.gcc` as buildInputs.

Unfortunately these toolchains aren't built by hydra, so cache.nixos.org misses, and I have to compile 2 full gcc toolchains on my poor little laptop :(.

It would be nice to have at least C toolchains built for every cross-platform that nixpkgs supports, so that folks doing cross-development can get up and running quickly.

**To Reproduce**

1. Create a shell.nix that pulls in `pkgsCross.mingwW64.buildPackages.gcc` and `pkgsCross.mingw32.buildPackages.gcc` as buildInputs.
2. Run `nix-shell`. Observe that you're now compiling two full gcc toolchains before you can do anything.

**Expected behavior**

nix-shell should find a cache hit for those packages, and let me start hacking quickly :).

**Additional context**

My first impulse was to send a PR adding `mingw64 = pkgsCross.mingwW64.buildPackages.gcc` and `mingw32 = pkgsCross.mingw32.buildPackages.gcc` to all-packages.nix, but @samueldr suggested this would not be the correct approach. So I'm filing this issue to get some guidance on how we could get cross-compiler derivations cached correctly.

Note that some cross-compilers do get cached, as a side-effect of being pulled in as deps of either Mobile NixOS or various arm/avr tools that need access to a cross-compiler. Unfortunately, nixpkgs doesn't have anything that depends on a windows cross-compiler in all-packages.nix, so the mingw packages aren't getting cached.

While I personally care about mingw, it would probably be nice to provide cached cross-compilers for all target hosts that nixpkgs supports.

**Notify maintainers**

I have no idea who this is :/ I was told to @edolstra for wisdom on how to structure things correctly, but I don't know who else is an expert on the pkgsCross corner of the universe.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101814
