From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] TensorFlow ecosystem: `tensorflow` should never be in `propagatedBuildInputs`
Date: Mon, 31 Jan 2022 23:57:01 +0000
Message-ID: <157611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157611
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a followup to https://github.com/NixOS/nixpkgs/pull/156808 to provide the same benefits to the tensorflow package. The tl;dr is that including `tensorflow` in `propagatedBuildInputs` makes it extremely difficult for users wanting to use `tensorflowWithCuda`, effectively forcing them to use overlays. The solution is simple: never put `tensorflow` in `propagatedBuildInputs` and instead let users pick `tensorflow` or `tensorflowWithCuda` as they see fit.

I updated all of the offending, non-broken packages in nixpkgs. The following packages include `tensorflow` in their `propagatedBuildInputs` but are marked as broken, so they were left unchanged:
* https://cs.github.com/NixOS/nixpkgs/blob/54cbee8d9700668eaa51219f6c852b4019cfd2ba/pkgs/development/python-modules/rl-coach/default.nix?q=repo%3Anixos%2Fnixpkgs+tensorflow+language%3ANix#L34
* https://cs.github.com/NixOS/nixpkgs/blob/54cbee8d9700668eaa51219f6c852b4019cfd2ba/pkgs/development/python-modules/graph_nets/default.nix?q=repo%3Anixos%2Fnixpkgs+tensorflow+language%3ANix#L29 (graph_nets is not itself marked as broken but depends on dm-sonnet which is broken)

Assuming this PR is accepted, I'll update https://nixos.wiki/wiki/Tensorflow with a section noting that this is best practice for future packages depending on `tensorflow`.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157611
base-commit: 7325eb455b724ae2258b616bdd0e6072ae77442e
