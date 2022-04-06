From: "maxice8" <maxice8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drawing-1.0.0 fails to build with latest nixpkgs
Date: Wed, 06 Apr 2022 20:54:59 +0000
Message-ID: <167584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167584
X-GitHub-Login: maxice8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

See log gotten from `nix log -L`:
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/qpkv82jda9ywhjb0zvzl15rz8dq059cg-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/utils-bash/translations.sh
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
patching script interpreter paths in build-aux/meson/postinstall.py
build-aux/meson/postinstall.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/bin/python3"
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/3wlrw6hliazvdjh9cax84q9sih4f1438-drawing-1.0.0/lib --libexecdir=/nix/store/3wlrw6hliazvdjh9cax84q9sih4f1438-drawing-1.0.0/libexec         --bindir=/nix/store/3wlrw6hliazvdjh9cax84q9sih4f1438-drawing-1.0.0/bin --sbindir=/nix/store/3wlrw6hliazvdjh9cax84q9sih4f1438-drawing-1.0.0/sbin         --includedir=/nix/store/3wlrw6hliazvdjh9cax84q9sih4f1438-drawing-1.0.0/include         --mandir=/nix/store/3wlrw6hliazvdjh9cax84q9sih4f1438-drawing-1.0.0/share/man --infodir=/nix/store/3wlrw6hliazvdjh9cax84q9sih4f1438-drawing-1.0.0/share/info         --localedir=/nix/store/3wlrw6hliazvdjh9cax84q9sih4f1438-drawing-1.0.0/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/3wlrw6hliazvdjh9cax84q9sih4f1438-drawing-1.0.0  
[1mThe Meson build system[0m
Version: 0.61.2
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mdrawing[0m
Project version: [1m1.0.0[0m
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Program [1mdesktop-file-validate[0m found: [1;32mYES[0m (/nix/store/h3vh2qqw2qdz6glimxsx57x98q8xkga4-desktop-file-utils-0.26/bin/desktop-file-validate)
Program [1mappstream-util[0m found: [1;32mYES[0m (/nix/store/w222rdnm9dvqnsm706qpx1121rvib6la-appstream-glib-0.7.18-dev/bin/appstream-util)
Program [1mglib-compile-schemas[0m found: [1;32mYES[0m (/nix/store/7zjxincx83qnxkrpanblkngz5y8y6wc4-glib-2.72.0-dev/bin/glib-compile-schemas)
[1mMessage:[0m Making a list of icons
Found pkg-config: [1m/nix/store/0z00vlfwjq6x0n9zcv47kns7shqccpl7-pkg-config-wrapper-0.29.2/bin/pkg-config[0m (0.29.2)
Program [1mglib-compile-resources[0m found: [1;32mYES[0m (/nix/store/7zjxincx83qnxkrpanblkngz5y8y6wc4-glib-2.72.0-dev/bin/glib-compile-resources)
src/meson.build:12: [1;33mWARNING:[0m Project targeting '>= 0.50' but tried to use feature deprecated since '0.48.0': python3 module.
Configuring [1mdrawing[0m using configuration
Program [1mitstool[0m found: [1;32mYES[0m (/nix/store/skhq5l01s0mm8r03jccakdnlckdrrzqw-itstool-2.0.6/bin/itstool)

help/meson.build:8:7: [1;31mERROR:[0m Object <[ExternalProgramHolder] holds [ExternalProgram]: <ExternalProgram 'itstool' -> ['/nix/store/skhq5l01s0mm8r03jccakdnlckdrrzqw-itstool-2.0.6/bin/itstool']>> of type ExternalProgram does not support the `not` operator.

A full log can be found at [1m/build/source/build/meson-logs/meson-log.txt[0m
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to `nixpkgs`
```json
    "nixpkgs": {
      "locked": {
        "lastModified": 1649225869,
        "narHash": "sha256-u1zLtPmQzhT9mNXyM8Ey9pk7orDrIKdwooeGDEXm5xM=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "b6966d911da89e5a7301aaef8b4f0a44c77e103c",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
3. Have `drawing` in your `system.Packages` or `home.Packages`
4. Try to rebuild

### Expected behavior
A clear and concise description of what you expected to happen.

Build successfully

### Notify maintainers

@mothsart

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220406.b6966d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - channels(root): `"home-manager-21.11.tar.gz, nixos"`
 - channels(howard): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167584
