From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.phik build failure
Date: Wed, 11 May 2022 00:13:34 +0000
Message-ID: <172420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172420
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
```
 nix-shell -p '(python39Packages.phik.overrideAttrs (oldAttrs: { doCheck = false; doInstallCheck = false; }))'
```
### Build log
```
building '/nix/store/sadfdrx0ls5b515wg3n702bb242h007g-python3.9-phik-0.12.2.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
unpacking source archive /nix/store/8vvdkz9lpk3zfxvxf1czr4xl3zg5a7dm-phik-0.12.2.tar.gz
source root is phik-0.12.2
setting SOURCE_DATE_EPOCH to timestamp 1647881119 of file phik-0.12.2/PKG-INFO
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/opt/revr/tmp/nix-build-python3.9-phik-0.12.2.drv-0/phik-0.12.2/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 20, in <module>
    from skbuild import setup as sk_setup
ModuleNotFoundError: No module named 'skbuild'
error: builder for '/nix/store/sadfdrx0ls5b515wg3n702bb242h007g-python3.9-phik-0.12.2.drv' failed with exit code 1;
       last 10 log lines:
       > configuring
       > no configure script, doing nothing
       > building
       > Executing setuptoolsBuildPhase
       > Traceback (most recent call last):
       >   File "/opt/revr/tmp/nix-build-python3.9-phik-0.12.2.drv-0/phik-0.12.2/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "setup.py", line 20, in <module>
       >     from skbuild import setup as sk_setup
       > ModuleNotFoundError: No module named 'skbuild'
       For full logs, run 'nix log /nix/store/sadfdrx0ls5b515wg3n702bb242h007g-python3.9-phik-0.12.2.drv'.

```
### Additional context
Add any other context about the problem here.

### Notify maintainers
@mweinelt @trofi @jonringer @melsigl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1160.62.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.9 (Maipo), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(alex): `"nixpkgs"`
 - nixpkgs: `/u/alex/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172420
