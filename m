From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] ocamlPackages: update a bunch of libraries from the mirage universe
Date: Tue, 03 Aug 2021 12:56:01 +0000
Message-ID: <132550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132550
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* `Cstruct.len` has been finally deprecated in ctruct 6.0.1. A lot of libraries will have to be updated for this (see <https://github.com/ocaml/opam-repository/pull/19143>, <https://github.com/ocaml/opam-repository/pull/19142>).
* `tls` 0.14 breaks `paf`
* `paf` has a new release which supports `tls` 0.14 which breaks `git-paf` ~~which hasn't had a new release yet.~~
* `paf` >= 0.0.4 needs `letsencrypt` 0.3.0

More to come most likely, we are now waiting for a lot of `mirage-*` libraries to update as well as things like `conduit-lwt-unix`.

One thing to watch is also the use of `io-page-unix`. If nothing depends on it in nixpkgs anymore we can update `io-page`.

cc @vbgl for their information

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132550
base-commit: e68eba2dba2e7b8be6506ea10e467c1e5932bf7a
