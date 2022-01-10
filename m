From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-server: 3.12.0 -> 4.0.1
Date: Mon, 10 Jan 2022 01:33:38 +0000
Message-ID: <154215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154215
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates code-server to 4.0.1 (VS Code v1.63.0).

Incorporates some changes to the build process from openvscode-server and #152266:

* Refactored esbuild patches to a function
* Removed unused `zip` dependency
* Simplified `outputHash` of `yarnCache`
* Darwin builds were failing with PermissionError: [Errno 1] Operation not permitted: '/usr/sbin/pkgutil'. Version 1.62.3 originally built successfully for Darwin on OfBorg when 1.62.3 was released, but now fails to build locally on my macOS 12 machine. I could not determine what changed to cause builds to start erroring, but was able to fix the error by upgrading npm's built-in node-gyp to the nixpkgs version.
Added CoreServices framework. Fixes the following Darwin build warnings: No receipt for 'com.apple.pkg.CLTools_Executables' found at '/'., No receipt for 'com.apple.pkg.DeveloperToolsCLILeo' found at '/'., No receipt for 'com.apple.pkg.DeveloperToolsCLI' found at '/'.
* Removed the download of nodeSources, instead linking the headers from the nodeJs package as suggested by https://nixos.org/manual/nixpkgs/stable/#javascript-tool-specific under "having trouble with node-gyp?"
* @parcel/watcher does not currently build on Darwin, so uses the prebuilt binary for that module.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154215
base-commit: 6a7bafcb0fd068716ca6659e59d197044c41a9a7
