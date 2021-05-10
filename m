From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/34] tcl: add Tcl packaging support
Date: Mon, 10 May 2021 17:14:34 +0000
Message-ID: <122472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

I am a software engineer at FlightAware, and recently received approval to release some of the tooling that our internal overlay adds for packaging Tcl projects. I think this PR has the potential to make Nix a very compelling tool for working with Tcl (particularly because Tcl does not currently have any actively-maintained package manager).

Currently, it's a bit of a hassle to package software in nixpkgs that depends on Tcl packages. In general, packaging a Tcl application requires you to do the following:
* Manually identify all Tcl packages that your program depends on (directly or transitively) and add a wrapper that will set TCLLIBPATH to the appropriate locations in the store
* Add common Tcl-related configuration flags (thankfully, these are generally pretty standard across Tcl packages and are described by the Tcl Extension Architecture)
* Set TCLLIBPATH appropriately in the checkPhase / installCheckPhase to be able to actually find whatever packages were installed in order to run tests
* Explicitly identify wherever any installed Tcl packages were placed in lib/ and expose that in the passthru to aid other packages in setting up their TCLLIBPATH wrappers

This becomes really unwieldy when you're trying to package something where the dependency tree contains a large number of Tcl packages. At FlightAware, many of our internal Tcl packages have this problem, and it's impractically burdensome just to set up the TCLLIBPATH wrappers manually. Furthermore, the dev experience is also fairly poor compared to something like Python (ie, you can't very well just say `nix-shell -p someTclPackage tcl` and expect to be able to `package require whateverPackage` from `tclsh`).

###### Things done
This PR adds some conveniences for Tcl packaging that are loosely styled after those available for Python. Specifically, there are two major components:

1. A `mkTclDerivation` function, exposed in `tcl`'s passthru. This is just a wrapper around `stdenv.mkDerivation` that mostly just adds a few configuration flags, a dependency on Tcl, and the `tclPackageHook` (described below).
2. A `tclPackageHook`, which populates TCLLIBPATH based on the location of any installed `pkgIndex.tcl` files, propagates this to anti-dependencies, and causes any installed binaries to be automatically wrapped with a TCLLIBPATH wrapper.

This lets you do convenient things like
```
$ nix-shell -p tclx tcl --command "tclsh"
% package require Tclx
8.4
```
which currently isn't possible with Tcl packages in nixpkgs.

I've taken the liberty of incorporating the new Tcl packaging code to many of the Tcl packages already present in nixpkgs. This seems to have been pretty successful in simplifying them.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122472
base-commit: d0fd8a029de0b3a1f4b81d020893b337f35a4348
