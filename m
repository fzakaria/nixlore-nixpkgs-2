From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lapack: enable tests & remove python dependency
Date: Sat, 13 Feb 2021 17:51:11 +0000
Message-ID: <113021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113021
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
90326ba624ddfbd3b7f9eb3995994644cee804fb mentions enabling them and did set doCheck = true, but that doesn't actually work, because ~~the cmake generated Makefiles do not have the right targets~~ it was missing the flag to enable them.

As the python dependency is only needed for tests (edit: in the Makefiles, but not in cmake), ~~but they do not work,~~
we can just remove it.

~~It would obviously be better to enable them instead, but ~~ lapack seems to
have 3 semi-incompatible build systems, ~~and the tests seem to only work
with the Makefiles, which we do not and probably also do not want to
use.~~

See https://github.com/Reference-LAPACK/lapack/issues/488 as for why we wouldn't want to use the Makefiles.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/113021
base-commit: 584d8cf939291ca6719e3cec190533dc95cae29a
