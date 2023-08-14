From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vmware-horizon-client
Date: Mon, 14 Aug 2023 06:45:58 +0000
Message-ID: <249051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249051
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *vmware-horizon-client* with `env NIXPKGS_ALLOW_UNFREE=1 nix shell --impure github:NixOS/nixpkgs#vmware-horizon-client`
2. Notice build failure

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/4l23b1hn92ihijylsc9hr0vyfwiq8xcs-src
source root is src
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/jnz3cf3pq7qcgjqfxvscilyjc6wzqhks-chrootenv/lib --libexecdir=/nix/store/jnz3cf3pq7qcgjqfxvscilyjc6wzqhks-chrootenv/libexec         --bindir=/nix/store/jnz>
The Meson build system
Version: 1.1.1
Source dir: /build/src
Build dir: /build/src/build
Build type: native build
Project name: chrootenv
Project version: undefined

meson.build:1:0: ERROR: Executables created by c compiler gcc are not runnable.
```
### Additional context

Tested with 100a1550b0e7a64b960c625b656f9229bdef5f87

### Notify maintainers
@buckley310

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ry2fd2lgrqkqmxdx9xzqp7ix1xnrav10-nixos-unstable-2023-05-06`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249051
