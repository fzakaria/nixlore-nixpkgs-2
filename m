From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sublime-music
Date: Mon, 07 Aug 2023 10:47:27 +0000
Message-ID: <247715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247715
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build sublime-music

### Build log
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
Sourcing python-catch-conflicts-hook.sh
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/8czzz1mrp6jjd9n7w2sg0miq0f55gykw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/player_tests/mpv_tests.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing flitBuildPhase
Fetching list of valid trove classifiers                         I-flit.validate
Couldn't get list of valid classifiers to check against          W-flit.validate
Zip timestamps will be from SOURCE_DATE_EPOCH: 1980-01-02 00:00:00  I-flit_core.wheel
Copying package file(s) from sublime_music                     I-flit_core.wheel
Writing metadata files                                         I-flit_core.wheel
Writing the record of files                                    I-flit_core.wheel
Built wheel: dist/sublime_music-0.12.0-py3-none-any.whl        I-flit_core.wheel
Finished executing flitBuildPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./sublime_music-0.12.0-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement python-mpv (from sublime-music) (from versions: none)
ERROR: No matching distribution found for python-mpv
```
### Additional context

Bisected the failure to 076a0b1eebe75d7acbe2fa319d7b470c51943999.

### Notify maintainers

@onny (for python-mpv) @sumnerevans @albakham

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247715
