From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: ignore duplicates in addToSearchPath
Date: Sat, 20 Feb 2021 17:07:38 +0000
Message-ID: <113800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113800
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`addToSearchPath` may be called several times with the same parameters, causing the involved variable to contain duplicate entries. A side effect is that some Perl scripts end up with very long shebangs, which break on macOS #113330.

This PR is a two-line change to avoid duplicates directly in `addToSearchPath`. Assuming that all search paths are scanned left to right, since `addToSearchPath` appends the new entries to the end, this change should not have any practical effect beyond reducing the size of the variables.

###### Things done

I have only tested manually that the new `addToSearchPath` behaves as intended, and I have built *some* of the bootstrap derivations on macOS successfully.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/113800
base-commit: d3c0bb58c85a3332025629322f66f7fc4eaae9e5
