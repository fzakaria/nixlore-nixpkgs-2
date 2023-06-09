From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/buildkite-agents: simplify service definition
Date: Fri, 09 Jun 2023 03:44:40 +0000
Message-ID: <236778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236778
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tidying up the buildkite-agents module.

###### Things done

* Swaps buildkite agent hooks from specific hooks to `attrsOf lines` to be more flexible in the face of upstream changes.
  + There have been some additions already that were not supported (i.e. `pre-bootstrap`, `agent-startup`, and `agent-shutdown`)
* Builds hooks using `writeShellApplication` so that `EOF` isn't clobbered in hooks (and are shellchecked)
* Clarifies the assertion that `config.services.buildkite-agents.<name>.{hooksDir,hooks.<name>}` are mutually exclusive
* Remove `with`
* Format with nixpkgs-fmt

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I have verified the hooks and assertions work on a production system.  I am waiting on the vm tests to run locally (edit: they passed).

I split these commits so that they could be reviewed more easily, but let me know if I should squash them.

I don't think this warrants a release note entry, since this is a non-breaking change (except for maybe shellcheck running on hook scripts).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236778
base-commit: 7c67f006ea0e7d0265f16d7df07cc076fdffd91f
