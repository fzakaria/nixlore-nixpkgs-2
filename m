From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] jax: init at 0.2.19, jaxlib: init at 0.1.71
Date: Thu, 19 Aug 2021 22:24:41 +0000
Message-ID: <134894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134894
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packaging of the JAX (https://github.com/google/jax) library. JAX is a modern framework for differentiable programming. The `jax` package uses `jaxlib` as it's "backend". Currently only the CPU backend running on x86_64-linux is packaged.

TODO, unfinished items left to future PRs:
- [x] Fix `jnp.array([1, 2, 3])`.
- [x] Run the jax test suite.
- [x] GPU backend support
- [ ] TPU backend support
- [ ] Fix the build on macOS. Currently segfaults when running the test suite.

Useful resources:
* https://jax.readthedocs.io/en/latest/developer.html#running-the-tests
* https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md

###### Things done
Created derivations for the jax and jaxlib python packages.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134894
base-commit: 06bc3335d6debc11ffc003fc5d5d2dfa44fcf1b5
