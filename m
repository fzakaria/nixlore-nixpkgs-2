From: "ethinx" <ethinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.libtmux
Date: Thu, 16 Mar 2023 16:02:20 +0000
Message-ID: <221505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221505
X-GitHub-Login: ethinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
The derivation failed to build on macOS at test stage
```
# nix-shell -p python310Packages.libtmux -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz
```
### Build log
```
...
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: libtmux
pytestCheckPhase
Executing pytestCheckPhase
Disabled tests path "test_test.py" does not exist. Aborting
error: builder for '/nix/store/1wbl1f7niy3dqz173dyy582nmx64mxzl-python3.10-libtmux-0.21.0.drv' failed with exit code 1;
       last 10 log lines:
       > running install tests
       > no Makefile or custom installCheckPhase, doing nothing
       > pythonCatchConflictsPhase
       > pythonRemoveBinBytecodePhase
       > pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: libtmux
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > Disabled tests path "test_test.py" does not exist. Aborting
       For full logs, run 'nix log /nix/store/1wbl1f7niy3dqz173dyy582nmx64mxzl-python3.10-libtmux-0.21.0.drv'.
```
### Additional context
Encounter this problem when build `tmuxp`, as `libtmux` is the dependency.

### Notify maintainers

@otavio

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(ethinx): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221505
