From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildDunePackage: use dune install instead of opaline
Date: Mon, 07 Dec 2020 08:57:56 +0000
Message-ID: <106150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106150
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

By using `dune install` over `opaline`, we make `dune` (and of course `ocaml` and `findlib`) the sole "static" dependency of any dune package and thus get rid of circular dependency (or bootstrapping) issues because of `opaline`. More specifically: currently we need to build `opaline` and all its dependencies `opam-file-format` without `dune`. Also we can't enable tests for `opam-file-format` since `alcotest` is built using `buildDunePackage`. This would be no issue if we use dune's install implementation.

I've tested this change using `nixpkgs-review` so far and it doesn't break anything new in the standard `ocamlPackages` set.

I'm wondering whether this should be PR'd against `staging` rather than `master` since it changes around 600 ocamlPackages which all exist in multiple versions.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106150
base-commit: 49853c69f582d3c9a8dd013495c9461709d1b7af
