From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lp_solve: 5.5.2.5 -> 5.5.2.11
Date: Tue, 17 Aug 2021 03:43:23 +0000
Message-ID: <134393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134393
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Bump barely updated `lp_solve` to latest release and fix build on Darwin (working on this to build `shogun` on Darwin).

###### Things done

- Use the generic builder and override build and install phases instead of using `buildCommand` and missing phases and hooks, like `fixupPhase`.
- Fix build on Darwin by using the proper build script (`ccc.osx`).
  - Add `cctools` to build inputs because `ccc.osx` uses the `libtool` command.
  - The `install_name` of the library is not set so fix it with `fixDarwinDylibNames`.
- Install headers into the expected location `$out/include/lpsolve` instead of `$out/include`. This follows what other distro do, and fixes `shogun` (the only package using `lp_solve`) that cannot find it otherwise.

---------

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all packages that depend on this change (only `shogun`).
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134393
base-commit: 3788c68def67ca7949e0864c27638d484389363d
