From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ocamlPackages.janeStreet{,_0_9_0}: join the ocamlPackages fix point, allowing overriding to work as expected
Date: Fri, 19 Feb 2021 15:35:42 +0000
Message-ID: <113696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113696
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix long standing `ocamlPackages` issue #75485: The `janeStreet` package set is maintained as a sub set of `ocamlPackages`  and merged into it using `liftJaneStreet` in a second step. This is not an issue in itself, however inner-janestreet dependencies are done by using a `rec` set in the respective nix expressions. This means that `janeStreet` packages are oblivious to overrides being done in `ocamlPackages` to other `janeStreet` packages and use the original derivation regardless.

This is now fixed, see the commit message of ff40bbe for an example of this.

Another issue arising due to this is that `janeStreet` packages are both available via `ocamlPackages.package` and `ocamlPackages.janeStreet.package`. This creates an issue with overriding as overriding one the two attributes will always be ignored, as we only can use either `ocamlPackages` or `ocamlPackages.janeStreet` as the `self` fix point to get dependencies from.  Due to `liftJaneStreet` it feels more natural to use the top level attribute. To prevent confusion in the future we add a warning when using `ocamlPackages.janeStreet` instead of the top level attributes (2f413da).

cc @nomeata (original reporter) @vbgl

GitHub thingy: Resolves #75485.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113696
base-commit: 2c8e88dabe0f0830d0dcbd94a23b0ad8f1145102
