From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Wed, 16 Dec 2020 19:42:41 +0000
Message-ID: <107056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Interactive Data Language (IDL) is an array-oriented programming language and commercial software similar to MATLAB, and GNU Data Language (GDL) is a free and open source implementation of IDL.

Making this program available in nixpkgs makes the IDL/GDL runnable on NixOS and other supported platforms, and may benefit researchers and students in the realm of astronomy and atmospheric science. (It is [hard to install IDL on NixOS](https://discourse.nixos.org/t/how-to-install-idl-interactive-data-language-on-nixos/8448) )

This package depends on overridden `plplot` in order to have PlPlot drivers.

Status of Darwin support:
*   Though efforts are made to support Darwin (by choosing MPICH instead of OpenMPI, making libfabric and udunits build on Darwin, etc.), the built are still blocked by some dependencies.
*   The current issue is the `plplot` with `wxmac` backend (driver) failing to find `<Carbon/Carbon.h>`, which would be solved by injecting `graphite2` somewhere. (See [the issue comment](https://github.com/NixOS/nixpkgs/pull/107056#issuecomment-927172738))
*   As soon as the dependency issues get solved (by other PRs), this package should build. Please file an issue or another PR if it doesn't.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after) (1247605984)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107056
base-commit: 9aeeb7574fb784eaf6395f4400705b5f619e6cc3
