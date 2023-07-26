From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 26 Jul 2023 09:00:03 +0000
Message-ID: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the issue description with the latest status.

### Background

We are going to adopt  [`build`](https://github.com/pypa/build) as our bootstrap build front-end, [`flit-core`](https://github.com/pypa/flit) as our bootstrap build backend, and [`installer`](https://github.com/pypa/installer) as our bootstrap wheel installer.

This is based heavily on [this gist](https://gist.github.com/K900/6f8a56ece9240d3d101d3d03fc49e9d6) that @K900 shared with me. The only difference is that `build` is not used to bootstrap itself, which simplifies the build a little.

I want to acknowledge prior work from @FRidh in https://github.com/NixOS/nixpkgs/pull/105714 and @mweinelt in https://github.com/NixOS/nixpkgs/pull/232451, which introduced me to this idea.

### TLDR

There are a lot of commits in this PR – continue reading to find out why. I think this is a good approach in the long term, but I expect some breakages will be teased out on Hydra or afterward. I am confident that all packages can be fixed quickly once we've noticed a breakage.

### How do I review this monstrosity?

Thank you in advance!!! The description below will explain in more detail the changes, but I have split up the commits into the following sections:

1. The most important commits to review come first. Their descriptions should explain what they do. This includes the implementation of the bootstrapping, hooks, and key package updates. These are worth reviewing carefully.

2. What follows that is a series of commits that fix up packages to add build dependencies, patch version constraints, fix tests, etc. Each is small and self-explanatory. I suggest sampling some that seem interesting. I tried to use similar commit messages for similar changes, and they are ordered alphabetically by attribute path.

3. The final set of commits all have the commit message "add wheel dependency", and (unless I messed up by accident) they only add `wheel` to a package's nativeBuildInputs, because it is no longer being propagated automatically. I don't recommend reading these unless you really want to, but they are also ordered alphabetically by attribute path.

### Description of changes

This PR starts with a few commits updating maintainers, then about a dozen and a half of core commits, followed by a long, long tail of commits fixing things found based on the approach I am taking.

The core commits roughly do the following:

1. Create python3.pkgs.bootstrap.{build,flit-core,installer} packages.
4. Modify pypaBuildHook using build and introduce pypaInstallHook using installer.
5. Swap pipBuildHook for pypaBuildHook and pipInstallHook for pypaInstallHook.
6. Move tests for packages involved in bootstrapping to passthru to avoid cycles.
7. Update wheel to a version that builds with flit-core to break its dependency cycle with setuptools.
8. Clean up dependencies on boostrapped-pip.
9. Update setuptools and pip to the latest versions. This turned out not to be strictly necessary, but I had already tested a lot of things with it before I realized this.

The reason for this long tail of commits is based on a few differences / design decisions:

1. The old `pipBuildHook` adds `pip` and `wheel` to the PYTHONPATH. The new `pypaBuildHook` only includes `build`. This is a design decision: I think introducing as little into the environment as possible simplifies understanding how builds work. The consequence, however, is that any package that builds with `setuptools` implicitly needs `wheel` as defined in its PEP 517 [get_requires_for_build_wheel](https://peps.python.org/pep-0517/#get-requires-for-build-wheel) hook. When this is missing, build will fast-fail with an error message. I've done my best to identify the couple hundred of packages that need this added to its nativeBuildInputs, but I expect some will slip by and require fixing after the fact. Sorry!

2. Another consequence of this change is that `pip` is no longer part of the default PYTHONPATH, and so some packages need to add it explicitly in their tests.

3. `build` does both pyproject.toml validation and stricter dependency checking by default. This means some packages will need patching to its pyproject.toml or additional dependencies added to its nativeBuildInputs. I have also tried to identify as many of these as I could ahead of time.

4. The new version of setuptools issues a deprecation warning when `pkg_resources` is imported. Some projects turn all warnings into errors during tests and so will need to be patched to ignore the warning.

### Next steps

1. Appreciate any feedback on the approach. Even though there are a lot of commits here already, I don't care about sunk cost and don't mind backing out anything, doing it in smaller chunks, or anything else.

2. If this approach seems reasonable, then any feedback or help with testing is welcome. Note that these changes seem to be used in the build path of LLVM, so you will need to build some stuff if testing locally even if testing on a branch with Hydra artifacts. I will commit to keeping this PR up to date with staging when merge conflicts are discovered.

3. Documentation. I haven't gotten around to doing that yet.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245509
base-commit: c123306737672d77f881c98e59b860ca89b74846
