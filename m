From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_ocamlPackages.conduit,_cohttp:_=E2=86=92_3.0.0?=
Date: Mon, 16 Nov 2020 11:04:47 +0000
Message-ID: <103961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103961
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Changelogs:

* <https://github.com/mirage/ocaml-cohttp/releases/tag/v3.0.0>
* <https://github.com/mirage/ocaml-conduit/pull/311>, <https://github.com/mirage/ocaml-conduit/releases/tag/v3.0.0>

conduit 3.0.0 brings a few breaking API changes. So far it seems there is only really an updated cohttp version for these changes, so merging these updates depends on other packages being updated to reflect the API changes.

Since nothing seems to depend on conduit or cohttp >= 3.0.0 exclusively there also seems to be no rush or the necessity to have two versions in nixpkgs.

Currently the following packages would be broken by this PR:

* dune-release
* ocamlPackages.curly
* ocamlPackages.git-http, ocamlPackages.git-unix, ocamlPackages.irmin-git, ocamlPackages.irmin-http, ocamlPackages.irmin-unix
* ocamlPackages.opium
* ocamlPackages.prof_spacetime

To do:

* [ ] cohttp-top
* [ ] cohttp-mirage
* [ ] cohttp-lwt-jsoo
* [ ] conduit-mirage

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103961
base-commit: dd9d37aac56eb1fe6db10bee57ba7372da540ce2
