From: "jamesdbrock" <jamesdbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python310Packages.exceptiongroup enableDebugging Error: duplicated packages 'flit-core'
Date: Thu, 29 Sep 2022 07:15:40 +0000
Message-ID: <193467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193467
X-GitHub-Login: jamesdbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.exceptiongroup` fails to build with `enableDebugging`.

### Steps To Reproduce

Steps to reproduce the behavior:
1. In `nix-repl`:

   ```
   pkgs = import <nixpkgs> {}
   :b (pkgs.python310.override {self = pkgs.enableDebugging pkgs.python310;}).withPackages (p: [p.exceptiongroup])
   ```
### Screenshots
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing flit-build-hook
Using flitBuildPhase
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/3c5xf6mrw16l2mgr03zf8agqcvi24w5i-exceptiongroup-1.0.0rc8.tar.gz
source root is exceptiongroup-1.0.0rc8
setting SOURCE_DATE_EPOCH to timestamp 1654673935 of file exceptiongroup-1.0.0rc8/src/exceptiongroup/_version.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing flitBuildPhase
^MFetching list of valid trove classifiers                         I-flit.validate
Couldn't get list of valid classifiers to check against          W-flit.validate
Zip timestamps will be from SOURCE_DATE_EPOCH: 2022-06-08 07:38:55  I-flit_core.wheel
Copying package file(s) from src/exceptiongroup                I-flit_core.wheel
Writing metadata files                                         I-flit_core.wheel
Writing the record of files                                    I-flit_core.wheel
Built wheel: dist/exceptiongroup-1.0.0rc8-py3-none-any.whl     I-flit_core.wheel
Finished executing flitBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/exceptiongroup-1.0.0rc8/dist /build/exceptiongroup-1.0.0rc8
Processing ./exceptiongroup-1.0.0rc8-py3-none-any.whl
Installing collected packages: exceptiongroup
Successfully installed exceptiongroup-1.0.0rc8
/build/exceptiongroup-1.0.0rc8
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7n3cgdr6xfhilc6rixd6588l742dpqjh-python3.10-exceptiongroup-1.0.0rc8
patching script interpreter paths in /nix/store/7n3cgdr6xfhilc6rixd6588l742dpqjh-python3.10-exceptiongroup-1.0.0rc8
checking for references to /build/ in /nix/store/7n3cgdr6xfhilc6rixd6588l742dpqjh-python3.10-exceptiongroup-1.0.0rc8...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'flit-core': 
  flit-core 3.7.1 (/nix/store/d7iaqh4phlqjjh95vmq2aksxv0jf5b9s-python3.10-flit-core-3.7.1/lib/python3.10/site-packages)
  flit-core 3.7.1 (/nix/store/75nj4fdlhg60v5jb0plqwa5s1xh9x8gr-python3.10-flit-core-3.7.1/lib/python3.10/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
### Notify maintainers

@fabaff

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.9-200.fc36.x86_64, Fedora Linux, 36 (Workstation Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(jbrock): `"nixpkgs"`
 - nixpkgs: `/home/jbrock/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193467
