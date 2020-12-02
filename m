From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.bootstrapped-build: to replace pip
Date: Wed, 02 Dec 2020 17:18:00 +0000
Message-ID: <105714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105714
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`build` is a lightweight PEP 517 frontend for building wheels that could
replace pip for this purpose.

`installer` is a new project for installing wheels.

Why replace `pip` with `build` and `installer`? `pip` has a large
codebase doing many more things, and it vendors its dependencies.

See also https://github.com/FFY00/python-bootstrap

Might become significantly simpler if https://github.com/pypa/flit/pull/511 is merged.

###### Things done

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

## TODO

- [ ] separate python2 bootstrapping by splitting python2 infra from python3
- [ ] fix prefix https://github.com/pradyunsg/installer/issues/98 https://github.com/pradyunsg/installer/pull/94#issuecomment-1013876999
- [x] package `bootstrapped-build`
- [ ] write hook for `bootstrapped-build-installer`
- [ ] pass arguments to build backends
- [ ] set `pipInstallFlags = [ "--ignore-installed" ];` for each `bootstrapped-build` dep
- [ ] docs
- [ ] use bootstrapped-build to rebuild all the bootstrapping packages

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105714
base-commit: 023e49b62428cfd22adf5e43d82a4f7385e9b18f
