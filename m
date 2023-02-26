From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] github-runner: switch to `buildDotnetModule`
Date: Sun, 26 Feb 2023 15:16:40 +0000
Message-ID: <218455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218455
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR continues what @IvarWithoutBones started in https://github.com/NixOS/nixpkgs/pull/191541:

- Switch to `buildDotnetModule`:
  * Deprecates the custom nuget script
  * Provides most `nativeBuildInputs` and `buildInputs` implicitly
  * Simplifies wrapping (though I ran into an issue tracked here #218449)
  * Builds without explicit `buildPhase` based on the given `projectFile`.
  * Out-of-the-box support for `disabledTests`
  * The (unwrapped) runner files are now located in `lib/github-runner/` instead of `lib/` directly. As a result, `externals` are now also located under `lib/` (as the directory is addressed relative to binaries).
  * Smaller closure (not self-contained anymore)
- Retrieve the actual commit hash instead of a fake SHA1
- Removes some tests from `disabledTests` which do not exist anymore
- Adds a basic `installCheckPhase`
- At least on Linux, wrapping does not add any `LD_LIBRARY_PATH` entries anymore. Darwin still adds `libicu` to `LD_LIBRARY_PATH`.
- In the NixOS module, use `Runner.Listener configure` directly to register the runner
- Adds a basic NixOS test

Supersedes #191541
Fixes #169812

I tested the PR on NixOS with some of our workflows and everything seems to work as before.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218455
base-commit: bb92827c04244df13779317934fad26c75e2cc93
