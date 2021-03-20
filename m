From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to avoid python packages conflicts when changing stdenv?
Date: Sat, 20 Mar 2021 22:11:13 +0000
Message-ID: <117065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117065
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the Python stdenv via:

```
py39 = pkgs.python39.override {
  self = py39;
  stdenv = pkgs.llvmPackages_latest.stdenv
}
```

Then, I tried:

```
> nix-shell -p "py39.withPackages (p: [ p.freezegun ])" --run python
...
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'six':
  six 1.15.0 (/nix/store/qdjsq2wmgdxm99d071zviypb7ipplprk-python3.9-six-1.15.0/lib/python3.9/site-packages)
  six 1.15.0 (/nix/store/ldj5ixz2327yi3ak5d3aglc5qzbpd27h-python3.9-six-1.15.0/lib/python3.9/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
error: builder for '/nix/store/y2xkql653h1gq4fmbsa4vagbx2m2rjyd-python3.9-freezegun-1.1.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/3br135qqmfn9zq98hhg8clpdn14r69sa-python3-3.9.2-env.drv' failed to build
```

To avoid this error, now I use the overlay below, which ignores the check phase.

```
...
freezegun = freezegun.overridePythonAttrs (o: {
    doInstallCheck = false;
    doCheck = false;
    checkInputs = [ ];
})
...
```

Is there any other method to solve this error so that I don't need to ignore the check phase of every error packages?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117065
