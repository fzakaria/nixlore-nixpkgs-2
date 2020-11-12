From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] glibc: fix darwin -> linux cross compilation
Date: Thu, 12 Nov 2020 00:32:37 +0000
Message-ID: <103517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103517
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
darwin -> linux cross-compilation of glibc was broken for two reasons. This fixes both of them:

* A recent glibc update removed some code we were patching. I fixed this by removing the relevant part of the patch.
* When `NIX_COREFOUNDATION_RPATH` is set, we create a ld.so binary with an RPATH of [], but ld.so expects not to have an RPATH set at all. I fix this by unsetting the variable in the `glibc` derivation, as [suggested by](https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-644881990) @parthy, but I'm not sure this is the best solution (in particular, I'm not convinced we should be setting NIX_COREFOUNDATION_RPATH at all when host != darwin). However, this does get cross-compilation working for now.

Tested by doing `nix-build . --arg crossSystem '(import ./. {}).lib.systems.examples.gnu64' -A hello` on Darwin, copying the resulting closure onto a Linux box, and running `hello`.

This should only change code on the cross-compilation path, so it shouldn't cause any mass rebuilds.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103517
base-commit: a94cc8dc921112051cd477e4ded922acfd254fbe
