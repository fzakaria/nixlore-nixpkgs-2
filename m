From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libint: cmake build and SSE
Date: Mon, 09 Aug 2021 13:10:46 +0000
Message-ID: <133258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
@markuskowa 

#132879 

Libint docs recommend to perform the code compilation step with cmake. This also installs the required CMake files for Psi4. 

There are some caveats currently:
  - the fortran interface does not build anymore. In principle `-DENABLE_FORTRAN` should do the trick, but here it complains about missing fields of an imported struct and does not build
  - it only works with a build within the source-tree (I also don't know why, but this alone isn't a catastrophe I would say). The actual problem is, that cmake and ninja don't want to do this by default and I've bent the `configurePhase` and `buildPhase` somehow to allow this. But it seems hacky.


###### Things done

Code compilation phase is executed by CMake now.
I've added an option to use AVX optimisations and enabled SSE2 by default, as all x86_64 CPUs should have at least SSE2.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133258
base-commit: 1350415b5272cacdffea409e659e1bf8f5dd2685
