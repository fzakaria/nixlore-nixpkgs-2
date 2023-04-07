From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nix-template-rpm
Date: Fri, 07 Apr 2023 03:32:10 +0000
Message-ID: <225096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225096
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nix-template-rpm`. In this case I used:
```console
❯ NIXPKGS_ALLOW_INSECURE=1 nix shell nixpkgs#nix-template-rpm --impure
```
### Build log
```console
error: builder for '/nix/store/0ywrk5i0pki89ychl9mpynalxry38zy3-python2.7-toposort-1.10.drv' failed with exit code 1;
       last 10 log lines:
       > pythonRemoveBinBytecodePhase
       > pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: toposort
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >   File "<string>", line 1, in <lambda>
       >   File "/nix/store/q5cd2idrc3fwiq1kjib6znzjzndzcm93-python-2.7.18.6/lib/python2.7/importlib/__init__.py", line 37, in import_module
       >     __import__(name)
       > ImportError: No module named toposort
       For full logs, run 'nix log /nix/store/0ywrk5i0pki89ychl9mpynalxry38zy3-python2.7-toposort-1.10.drv'.
error: 1 dependencies of derivation '/nix/store/m2s1fylaq86rva6kjf9xi53zh27k9379-nix-template-rpm-0.1.drv' failed to build
```
### Notify maintainers

None

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 23.05 (Stoat), 23.05.20230403.53dad94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fb5ci6653i73gr10by36bxg2f5v69lwf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225096
