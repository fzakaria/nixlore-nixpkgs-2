From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Thu, 11 Feb 2021 12:26:37 +0000
Message-ID: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the requesting package's `name` as an input to `fetchCargoTarball()`
has the effect of changing the resulting path of `cargoDeps` when version
numbers change, which in turn leads to a mismatched `cargoSha256` checksum.
Replacing this `name` input with `pname` ensures that differing versions
of the same package will use the same `cargoDeps`. This is useful as it
preserves the ability to change or override the version number for a
package build without requiring a change of checksum.

Addresses #112763

###### Motivation for this change
With this patch in place the reproducer shown in #112763 works as expected:
```
[brantley@clubsoda:~/src/flox-rust-testing]$ cat default.nix 
{ version ? "1.0.0" }:

with import <nixpkgs> { };

rustPlatform.buildRustPackage rec {
  pname = "flox-rust-testing";
  inherit version;
  src = lib.cleanSource ./.;
  cargoSha256 = "109c8q10fib9rihy6lxbcmfjc28ys5yjzkla7z9xa2x1vxylp1r4";
}

[brantley@clubsoda:~/src/flox-rust-testing]$ nix-build -I nixpkgs=/tmp/nixpkgs
/nix/store/qf9d57qgwwqv40sya69063978lhb8akd-flox-rust-testing-1.0.0

[brantley@clubsoda:~/src/flox-rust-testing]$ nix-build -I nixpkgs=/tmp/nixpkgs --argstr version "1.2.3"
/nix/store/vvb6iln3n73l5fy3ykil992r9j1qp3dv-flox-rust-testing-1.2.3

[brantley@clubsoda:~/src/flox-rust-testing]$ 
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112764
base-commit: bb7ac64f10f6bd73660a79654b4b546840f2bf5b
