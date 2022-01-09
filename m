From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mautrix-signal fails to build
Date: Sun, 09 Jan 2022 12:40:13 +0000
Message-ID: <154133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154133
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently in the master branch, commit 27d2fe1e69deb1894f9113a1fe2ca43fb89c8ad1 (Sun Jan 9 12:12:50 2022 +0100). The package `mautrix-signal` fails to build.

### Steps To Reproduce
Steps to reproduce the behavior:

`nix build .#mautrix-signal` gives an error:
```console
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/vldifnd1pb6szxacl5lnb21fslh4758p-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/setup.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/mausignald
copying mausignald/rpc.py -> build/lib/mausignald
copying mausignald/types.py -> build/lib/mausignald
copying mausignald/signald.py -> build/lib/mausignald
copying mausignald/__init__.py -> build/lib/mausignald
copying mausignald/errors.py -> build/lib/mausignald
creating build/lib/mautrix_signal
copying mautrix_signal/__init__.py -> build/lib/mautrix_signal
copying mautrix_signal/version.py -> build/lib/mautrix_signal
copying mautrix_signal/config.py -> build/lib/mautrix_signal
copying mautrix_signal/puppet.py -> build/lib/mautrix_signal
copying mautrix_signal/portal.py -> build/lib/mautrix_signal
copying mautrix_signal/user.py -> build/lib/mautrix_signal
copying mautrix_signal/signal.py -> build/lib/mautrix_signal
copying mautrix_signal/__main__.py -> build/lib/mautrix_signal
copying mautrix_signal/get_version.py -> build/lib/mautrix_signal
copying mautrix_signal/matrix.py -> build/lib/mautrix_signal
copying mautrix_signal/formatter.py -> build/lib/mautrix_signal
creating build/lib/mautrix_signal/util
copying mautrix_signal/util/id_to_str.py -> build/lib/mautrix_signal/util
copying mautrix_signal/util/color_log.py -> build/lib/mautrix_signal/util
copying mautrix_signal/util/__init__.py -> build/lib/mautrix_signal/util
creating build/lib/mautrix_signal/web
copying mautrix_signal/web/provisioning_api.py -> build/lib/mautrix_signal/web
copying mautrix_signal/web/__init__.py -> build/lib/mautrix_signal/web
creating build/lib/mautrix_signal/db
copying mautrix_signal/db/__init__.py -> build/lib/mautrix_signal/db
copying mautrix_signal/db/user.py -> build/lib/mautrix_signal/db
copying mautrix_signal/db/upgrade.py -> build/lib/mautrix_signal/db
copying mautrix_signal/db/portal.py -> build/lib/mautrix_signal/db
copying mautrix_signal/db/puppet.py -> build/lib/mautrix_signal/db
copying mautrix_signal/db/message.py -> build/lib/mautrix_signal/db
copying mautrix_signal/db/reaction.py -> build/lib/mautrix_signal/db
creating build/lib/mautrix_signal/commands
copying mautrix_signal/commands/auth.py -> build/lib/mautrix_signal/commands
copying mautrix_signal/commands/typehint.py -> build/lib/mautrix_signal/commands
copying mautrix_signal/commands/signal.py -> build/lib/mautrix_signal/commands
copying mautrix_signal/commands/__init__.py -> build/lib/mautrix_signal/commands
copying mautrix_signal/commands/conn.py -> build/lib/mautrix_signal/commands
copying mautrix_signal/example-config.yaml -> build/lib/mautrix_signal
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/mausignald
copying build/lib/mausignald/types.py -> build/bdist.linux-x86_64/wheel/mausignald
copying build/lib/mausignald/__init__.py -> build/bdist.linux-x86_64/wheel/mausignald
copying build/lib/mausignald/signald.py -> build/bdist.linux-x86_64/wheel/mausignald
copying build/lib/mausignald/errors.py -> build/bdist.linux-x86_64/wheel/mausignald
copying build/lib/mausignald/rpc.py -> build/bdist.linux-x86_64/wheel/mausignald
creating build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/user.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/signal.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/example-config.yaml -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/__init__.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/portal.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/puppet.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/formatter.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/get_version.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/config.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/version.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/matrix.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
copying build/lib/mautrix_signal/__main__.py -> build/bdist.linux-x86_64/wheel/mautrix_signal
creating build/bdist.linux-x86_64/wheel/mautrix_signal/db
copying build/lib/mautrix_signal/db/__init__.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/db
copying build/lib/mautrix_signal/db/portal.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/db
copying build/lib/mautrix_signal/db/puppet.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/db
copying build/lib/mautrix_signal/db/message.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/db
copying build/lib/mautrix_signal/db/upgrade.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/db
copying build/lib/mautrix_signal/db/reaction.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/db
copying build/lib/mautrix_signal/db/user.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/db
creating build/bdist.linux-x86_64/wheel/mautrix_signal/util
copying build/lib/mautrix_signal/util/__init__.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/util
copying build/lib/mautrix_signal/util/id_to_str.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/util
copying build/lib/mautrix_signal/util/color_log.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/util
creating build/bdist.linux-x86_64/wheel/mautrix_signal/commands
copying build/lib/mautrix_signal/commands/__init__.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/commands
copying build/lib/mautrix_signal/commands/typehint.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/commands
copying build/lib/mautrix_signal/commands/conn.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/commands
copying build/lib/mautrix_signal/commands/auth.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/commands
copying build/lib/mautrix_signal/commands/signal.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/commands
creating build/bdist.linux-x86_64/wheel/mautrix_signal/web
copying build/lib/mautrix_signal/web/provisioning_api.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/web
copying build/lib/mautrix_signal/web/__init__.py -> build/bdist.linux-x86_64/wheel/mautrix_signal/web
running install_data
creating build/bdist.linux-x86_64/wheel/mautrix_signal-0.2.0+dev.unknown.data
creating build/bdist.linux-x86_64/wheel/mautrix_signal-0.2.0+dev.unknown.data/data
copying mautrix_signal/example-config.yaml -> build/bdist.linux-x86_64/wheel/mautrix_signal-0.2.0+dev.unknown.data/data/.
running install_egg_info
running egg_info
creating mautrix_signal.egg-info
writing mautrix_signal.egg-info/PKG-INFO
writing dependency_links to mautrix_signal.egg-info/dependency_links.txt
writing requirements to mautrix_signal.egg-info/requires.txt
writing top-level names to mautrix_signal.egg-info/top_level.txt
writing manifest file 'mautrix_signal.egg-info/SOURCES.txt'
reading manifest file 'mautrix_signal.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'mautrix_signal.egg-info/SOURCES.txt'
Copying mautrix_signal.egg-info to build/bdist.linux-x86_64/wheel/mautrix_signal-0.2.0+dev.unknown-py3.9.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/mautrix_signal-0.2.0+dev.unknown.dist-info/WHEEL
creating 'dist/mautrix_signal-0.2.0+dev.unknown-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'mausignald/__init__.py'
adding 'mausignald/errors.py'
adding 'mausignald/rpc.py'
adding 'mausignald/signald.py'
adding 'mausignald/types.py'
adding 'mautrix_signal/__init__.py'
adding 'mautrix_signal/__main__.py'
adding 'mautrix_signal/config.py'
adding 'mautrix_signal/example-config.yaml'
adding 'mautrix_signal/formatter.py'
adding 'mautrix_signal/get_version.py'
adding 'mautrix_signal/matrix.py'
adding 'mautrix_signal/portal.py'
adding 'mautrix_signal/puppet.py'
adding 'mautrix_signal/signal.py'
adding 'mautrix_signal/user.py'
adding 'mautrix_signal/version.py'
adding 'mautrix_signal/commands/__init__.py'
adding 'mautrix_signal/commands/auth.py'
adding 'mautrix_signal/commands/conn.py'
adding 'mautrix_signal/commands/signal.py'
adding 'mautrix_signal/commands/typehint.py'
adding 'mautrix_signal/db/__init__.py'
adding 'mautrix_signal/db/message.py'
adding 'mautrix_signal/db/portal.py'
adding 'mautrix_signal/db/puppet.py'
adding 'mautrix_signal/db/reaction.py'
adding 'mautrix_signal/db/upgrade.py'
adding 'mautrix_signal/db/user.py'
adding 'mautrix_signal/util/__init__.py'
adding 'mautrix_signal/util/color_log.py'
adding 'mautrix_signal/util/id_to_str.py'
adding 'mautrix_signal/web/__init__.py'
adding 'mautrix_signal/web/provisioning_api.py'
adding 'mautrix_signal-0.2.0+dev.unknown.data/data/example-config.yaml'
adding 'mautrix_signal-0.2.0+dev.unknown.dist-info/LICENSE'
adding 'mautrix_signal-0.2.0+dev.unknown.dist-info/METADATA'
adding 'mautrix_signal-0.2.0+dev.unknown.dist-info/WHEEL'
adding 'mautrix_signal-0.2.0+dev.unknown.dist-info/top_level.txt'
adding 'mautrix_signal-0.2.0+dev.unknown.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./mautrix_signal-0.2.0+dev.unknown-py3-none-any.whl
Requirement already satisfied: python-magic<0.5,>=0.4 in /nix/store/bjppar249s70kfsm569aw1zbilg6gd3h-python3.9-python-magic-0>
ERROR: Could not find a version that satisfies the requirement asyncpg<0.25,>=0.20 (from mautrix-signal) (from versions: none)
ERROR: No matching distribution found for asyncpg<0.25,>=0.20
```
### Notify maintainers
@expipiplus1 @Ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-21.05pre278406.d3f7e969b98"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154133
