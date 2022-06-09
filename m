From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] `flake.lib.nixosSystem`: Allow `nixpkgs.system` to be set modularly; improve error message
Date: Thu, 09 Jun 2022 10:00:57 +0000
Message-ID: <177012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177012
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Got a question today from someone who wanted to set `nixpkgs.system` modularly in a flake. They thought the `system` argument was the only way to set it, which it is not.

This is change is in line with the improvements that were intended for `eval-config.nix` but weren't implemented, presumably because of compatibility concerns.

Note that this is a simplification of the `nixosSystem` _interface_, relying on established options rather than repeating parameters for no good reason. The implementation could eventually be simplified too, by extracting a new entrypoint from `eval-config.nix`, similar to how `eval-config-minimal.nix` was extracted. I'm not doing that here because that would be a distraction.

The new error message when `system` is forgotten is:
```
nix-repl> (lib.nixosSystem { modules = [ { } ]; }).config.system.build.toplevel
error: The option nixpkgs.system has not been set. Please set it, or set nixpkgs.hostPlatform instead. Note that nixos-generate-config will set the latter for you in hardware-configuration.nix.
```
the old message was
```
error: attribute 'currentSystem' missing
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177012
base-commit: afe68158532d1ae444262683be921b1b3c9976a1
