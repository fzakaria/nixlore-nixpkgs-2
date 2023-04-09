From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sun, 09 Apr 2023 23:12:18 +0000
Message-ID: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

tl;dr: this PR offers a new approach to build arbitrary Julia environments in Nixpkgs, in the same style as `python.withPackages`. You can try it like this (using whatever packages you like):
```bash
gh pr checkout 225513 # Check out this branch
nix run --impure --expr 'with import ./. {}; julia.withPackages ["Plots" "JSON3"]'
```
### How does it work?

The steps are documented in `default.nix`. To summarize:

1. Establish a pinned version of the Julia [General](https://github.com/JuliaRegistries/General) registry. The version I've made is [here](https://github.com/CodeDownIO/General) and it's been specially preprocessed to add Nix sha256 hashes for every package version; more on this later.
2. Take our list of desired packages and invoke Julia's low-level package resolution function to get a full package closure, with UUIDs and version numbers for every desired package.
3. Generate a `.nix` file containing `fetchgit` calls for all the desired packages, leveraging sha256 hashes from the special registry.
4. Import the result of step 3 (IFD)
5. Construct a minimal Julia registry using the results of step 4. This minimal registry contains only the packages we need, and the `repo` fields have been replaced with on-disk paths in the Nix store.
6. Next, do a similar song and dance for Julia binary artifacts. Scan over all the downloaded packages and extract the artifacts they require, generating another `.nix` file.
7. Import the result of step 6 and use it to build an artifacts `Overrides.toml` pointing all the artifacts to local Nix store paths (IFD)
8. Assemble all of the above to create a Julia project folder and a Julia depot, then do a `makeWrapper` call on Julia to set everything up. You can optionally pass a boolean `precompile` to control whether everything gets precompiled.
9. Now you have a Nix-packaged Julia environment!

The only downside here is that this process involves IFD in step 4 and step 7. I'm hoping the benefits will outweigh the drawbacks here and the community will be willing to land this. In practical terms, the IFD means that Nix isn't able to process the package downloads and artifacts downloads in parallel, which means it takes a bit longer to run them sequentially. And possibly this isn't testable on Hydra. But still, Julia packaging has been a challenge for years and this gets it done!

If the IFD is a no-go, we could move the pieces around to make this a 2-step process where you first generate a set of `.nix` files, and then build them yourself, similar to [julia2nix](git@github.com:codedownio/julia2nix.git). IMO the ergonomics of that are worse though.

A couple other notes:

* I put the full list of Julia package names in `package-names.nix`. The only purpose of this is to expose them in an `attrset`, so that it's easy to explore the available packages in a Nix repl. I figure it's not too big of a file, but we could remove it.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225513
base-commit: 9a9178ba2a5021cb4e08aaabf70ac198e66eda1d
