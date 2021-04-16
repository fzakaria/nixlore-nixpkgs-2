From: "selaux" <selaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ja2-stracciatella 0.16.1 -> 0.17.0
Date: Fri, 16 Apr 2021 09:36:52 +0000
Message-ID: <119604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119604
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`0.17.0` has been available for some time. The build is a little bit bigger as some dependencies are usually fetched during configure / build.

###### Things done

- Removed `Cargo.lock` since it is now included in the repository
- Replaced patch file with `sed` calls, as much of it is dynamic
- Removed `boost` as dependency and added `rapidjson`
- Fetched non-included dependencies via `fetchurl`. Those are built and statically linked into the binary by the build itself.
- Added darwin dependencies and tested build on darwin
- Added `installCheckPhase` that runs unit tests. Those depend on installed files, so `checkPhase` was not possible

---------

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119604
base-commit: 715214faeb00363cd49d65ef7a5b03442fae0014
