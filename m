From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pkgconfig broken on staging due to pkg-config changes
Date: Fri, 29 May 2020 13:48:34 +0000
Message-ID: <89170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89170
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to build `python37Packages.cython` on macOS fails with an error in a setup hook:
```bash
$ nix-build . -QA python37Packages.cython 
these derivations will be built:
  /nix/store/daka1dk1fz1brphs16fscv0d95ib9ii4-python3.7-Cython-0.29.14.drv
building '/nix/store/daka1dk1fz1brphs16fscv0d95ib9ii4-python3.7-Cython-0.29.14.drv'...
builder for '/nix/store/daka1dk1fz1brphs16fscv0d95ib9ii4-python3.7-Cython-0.29.14.drv' failed with exit code 1; last 10 log lines:
  Sourcing python-remove-bin-bytecode-hook.sh
  Sourcing setuptools-build-hook
  Using setuptoolsBuildPhase
  Using setuptoolsShellHook
  Sourcing pip-install-hook
  Using pipInstallPhase
  Sourcing python-imports-check-hook.sh
  Using pythonImportsCheckPhase
  Sourcing python-namespaces-hook
  /nix/store/m6416k2rx74ms13mpjxx7lwhb6i8kyjf-python3.7-pkgconfig-1.5.1/nix-support/setup-hook: line 61: export: `NIX_@wrapperName@_TARGET_HOST_@suffixSalt@=1': not a valid identifier
error: build of '/nix/store/daka1dk1fz1brphs16fscv0d95ib9ii4-python3.7-Cython-0.29.14.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build . -QA python37Packages.cython`

**Expected behavior**
The package should be built and packages that depend on it should build as well.

**Additional context**
`git bisect` revealed commit c71ab32a678a98ce1ec069956bc55d6ea606f55c. Other Python versions (tested 2.7) seem to have the same problem.

**Notify maintainers**
@Ericson2314

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - channels(parthy): `"nixpkgs-20.09pre226586.571212eb839"`
 - nixpkgs: `<HOME>/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89170
