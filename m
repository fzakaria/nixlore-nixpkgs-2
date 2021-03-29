From: "jack-michaud" <jack-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: mypy-protobuf: 1.23 -> 2.4
Date: Mon, 29 Mar 2021 19:45:06 +0000
Message-ID: <117971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117971
X-GitHub-Login: jack-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates mypy-protobuf to the latest version.
Note: The major version change drops compatibility with python <= 3.5
https://github.com/dropbox/mypy-protobuf/blob/master/CHANGELOG.md

###### Motivation for this change
There are new features in the 2.4 version of this package (specifically protobuf optional field generation).

###### Things done
Updates `pkgs/development/python-modules/mypy-protobuf/default.nix`:
- Increments version number
- Updates `sha256` hash
- Disables for python versions below 3.6.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python38Packages.mypy-protobuf
- python38Packages.ortools
- python39Packages.mypy-protobuf
- python39Packages.ortools

- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117971
base-commit: 63be3d6498de5106aa88dc4bdb54dd806070d8d9
