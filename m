From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add new OCaml package `opam-0install` and all its dependencies
Date: Tue, 18 Apr 2023 01:19:36 +0000
Message-ID: <226748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226748
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add packages:

- `opam-client`, version 2.1.4 (shipped with [`opam`](https://opam.ocaml.org/)). It is the “client library for opam 2.1," which allows to perform "actions on the opam root, switches, installations, and front-end."
- `opam-solver`, version 2.1.4 (shipped with [`opam`](https://opam.ocaml.org/)). It is the “solver library for opam 2.1,” which takes care of “solver and Cudf interaction.” It “is based on the Cudf and Dose libraries, and handles calls to the external solver from opam.”
- [`0install`](https://0install.net/), version 2.18. It is a “decentralised installation system,” which “works on Linux, Windows and macOS” and is “fully open source.”
- `0install-solver`, version 2.18 (shipped with [`0install`](https://0install.net/)). It is `0install`'s “package dependency solver.
- [`opam-0install`](https://github.com/ocaml-opam/opam-0install-solver), version 0.4.3. It is an “opam solver using 0install backend”.
- `opam-0install-cudf`, version 0.4.3 (shipped with [`opam-0install`](https://github.com/ocaml-opam/opam-0install-solver)). It is an “opam solver using 0install backend using the CUDF interface”.

Change logs:

- [`opam-client` and `opam-server`](https://github.com/ocaml/opam/blob/2.1.4/CHANGES)
- [`0install` and `0install-solver`](https://github.com/0install/0install/blob/v2.18/CHANGES.md)
- [`opam-0install` and `opam-0install-cudf`](https://github.com/ocaml-opam/opam-0install-solver/blob/v0.4.3/CHANGES.md)

The dependencies between those Nix packages are a bit peculiar. Here they are, with an arrow meaning “depends on” (or “uses as input”):
```mermaid
  graph TD;
      opam-0install-cudf --> opam-0install;
      opam-0install-cudf --> 0install-solver;
      opam-0install --> 0install-solver;
      opam-0install --> opam-client;
      opam-0install --> opam-solver;
      0install-solver --> 0install;
      0install --> 0install-solver;
      opam-solver --> opam-0install-cudf
      opam-client --> opam-solver;
```
The peculiarity comes from `opam-0install-cudf` relying on `opam-0install` to provide `version` and `src`, as I've seen done in other groups of packages, while not actually needing it to build. This makes the individual commits hold very little sense, considering that they only work when taken all together.

The motivation behind all this works is to make available `opam-0install` to [play with lower bounds of OCaml packages](https://sim642.eu/blog/2022/03/13/ocaml-dependencies-lower-bounds-ci/).

Follow-up questions:

- Should we make `opam-0install` depend on `opam-0install-cudf` instead of the contrary? This would make `.../opam-0install/default.nix` depend on `.../opam-0install/cudf.nix` which is a bit odd, but it would at least break the dependency cycle. I don't have an opinion or a preference.

- The OPAM package for 0install is indeed called `0install`. In Nix-the-language, it is a tad annoying to manipulate variables with this name but it is doable, and therefore I preferred keeping that name. It forced me to juggle a bit with Nix constructs. Is there a better way to do what I did? (My problem being pattern matching on an attribute set containing a key starting with an integer.) Should we rename the package in eg. `zero-install` instead?

- There is a bunch of packages (including the newly-added `opam-client` and `opam-solver`) that depend on `opam` and all come from the repository or `opam`. Should we move them all to a common directory in `.../ocaml-modules/opam`?

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [X] x86_64-darwin
  - [X] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/226748
base-commit: cad85266953285d3d292692920889615c7269ff0
