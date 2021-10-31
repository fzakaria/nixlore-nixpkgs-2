From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-server: 3.9.0 -> 3.12.0
Date: Sun, 31 Oct 2021 02:28:00 +0000
Message-ID: <143930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143930
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates code-server to 3.12.0. This updates the underlying VS Code from v1.52.1 to v1.60.0.

*Changes to the build*
 * The `cloud-agent` subpackage is updated to 0.2.3.
 * `code-server` restructured their repository to pull in VS Code as an npm package instead of using a submodule. This required some build steps to be moved to after that package is installed, and required adding another install to the `yarnCache` subPackage.
 * VS Code and some extensions are now built using the `esbuild` binary. The `postinstall` script attempts to download esbuild, so I patched it out, and since the JS portion of esbuild's npm package does a strict version check on the binary's version, those specific esbuild versions are built as subPackages.
 * The `darwin-fsevents` patch is no longer necessary.

cc @colemickens as the creator of #142532.

Fixes #142532

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143930
base-commit: 509d236edf0056d05547c776140fe7cfcf2305bd
