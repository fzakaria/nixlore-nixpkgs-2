From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Tue, 03 Nov 2020 11:05:25 +0000
Message-ID: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Python programs look up their dependencies dynamically. To support this,
Python executables are wrapped and patched.

To find the dependencies to include when wrapping and patching, the
`wrapPythonPrograms` function would traverse the
`propagatedBuildInputs`. `propagatedBuildInputs` are dependencies that
need to be propagated during *build time*. While that is needed, we do
not want to have *all* propagated build inputs always as run-time
dependencies. Therefore, many derivations instead choose to set
`pythonPath`, which `wrapPythonPrograms` also considers.`pythonPath`,
however, is just an attribute that is not recursed into.

This commit implements `requiredPythonModules`, which was already set in
the `passthru` of Python packages for
`python.buildEnv`/`python.withPackages`. Now, it is also passed to the
builder, and `wrapPythonPrograms` will consider this environment
variable instead of `propagatedBuildInputs`. This change will thus
prevent unwanted bloat in wrappers. It also effectively replaces
`pythonPath`. Note we could have used `pythonPath` for this, but I want
to avoid that name because what we do is not exactly what `PYTHONPATH`
does.

Builders other than `buildPythonPackage` will typically need to pass
something like

    requiredPythonModules = with python3.pkgs; computeRequiredPythonModules [ sphinx ];

for run-time Python dependencies.

This change is a prerequisite to unifying how we deal with wrappers in
Nixpkgs. E.g., now we can look into a common method for dealing with
wrappers for Qt, Python and GApps without getting bloat from Python
packages.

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

### Tasks

- [x] Tested diffoscope. Closure size remained the same.
- [ ] change log stating backwards incompatible change
- [ ] update docs
- [x] replace `propagatedBuildInputs` treewide
- [x] replace `pythonPath` treewide

This is a backwards incompatible change. cc @jonringer as well as @adisbladis @DavHau @costrouc because of external tools.

Fixes https://github.com/NixOS/nixpkgs/issues/24128

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102613
base-commit: b08a133aed2f5b6171575922ab6d70ac6decc022
