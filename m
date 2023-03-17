From: "azzarello" <azzarello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rapid-photo-downloader
Date: Fri, 17 Mar 2023 18:37:11 +0000
Message-ID: <221706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221706
X-GitHub-Login: azzarello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `rapid-photo-downloader-0.9.34` (the current version in `unstable`)

### Build log
```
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
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
@nix { "action": "setPhase", "phase": "qtPreHook" }
qtPreHook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/04ncni868b18pvy6680sa94yskwb6l86-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/upgrade.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
error in rapid-photo-downloader setup command: 'python_requires' must be a string containing valid version specifiers; Invalid specifier: '>=3.6.*'
/nix/store/pw17yc3mwmsci4jygwalj8ppg0drz31v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
```
### Additional context

I was having the same issue that was fixed by #207166 until a few days ago and built `0.9.34` and worked flawlessly.
I am currently using the version it is supposedly trying to build. `rapid-photo-downloader --version` returns `rapid-photo-downloader 0.9.34`, so I do not understand why the build is needed in the first place.

### Notify maintainers

@jfrankenau
@callahad (because you made the last commit)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.6, NixOS, 23.05 (Stoat), 23.05pre464727.ac718d02867`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-stable-22.11"`
 - channels(cd): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221706
