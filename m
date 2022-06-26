From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixopsUnstable fails to build on nixos-unstable (66e8dceabcd)
Date: Sun, 26 Jun 2022 17:32:22 +0000
Message-ID: <179223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179223
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p nixopsUnstable`

### Build log
```console
[root@ralph:~]# nix-shell -p nixopsUnstable
this derivation will be built:
  /nix/store/kyrsh82b697w77py5m89jwwxyghxwjws-nixops-with-plugins-2.0.0-pre-7220cbd.drv
building '/nix/store/kyrsh82b697w77py5m89jwwxyghxwjws-nixops-with-plugins-2.0.0-pre-7220cbd.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
unpacking source archive /nix/store/0ynbnj0dnjagpgfvcvban49ggz0w2igw-nixops-7220cbd
source root is nixops-7220cbd
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file nixops-7220cbd/tests/unit/test_util.py
patching sources
Removing path dependencies
Finished removing path dependencies
Removing git dependencies
Finished removing git dependencies
installing
Running Sphinx v4.5.0
making output directory... done

Exception occurred:
  File "/build/nixops-7220cbd/nixops/state.py", line 10, in <module>
    class StateDict(collections.MutableMapping):
AttributeError: module 'collections' has no attribute 'MutableMapping'
The full traceback has been saved in /build/sphinx-err-go4bjf21.log, if you want to report the issue to the developers.
Please also report this if it was a user error, so that a better error message can be provided next time.
A bug report can be filed in the tracker at <https://github.com/sphinx-doc/sphinx/issues>. Thanks!
error: builder for '/nix/store/kyrsh82b697w77py5m89jwwxyghxwjws-nixops-with-plugins-2.0.0-pre-7220cbd.drv' failed with exit code 2
```
### Notify maintainers
@adisbladis @aminechikhaoui @domenkozar @edolstra @rbvermaa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@ralph:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.11 (Raccoon), 22.11pre387779.66e8dceabcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179223
