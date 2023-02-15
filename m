From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Syncthing aarch64 cross compilation
Date: Wed, 15 Feb 2023 14:15:20 +0000
Message-ID: <216480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216480
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Go to nixpkgs folder
2. `nix-build -A pkgsCross.aarch64-multiplatform.syncthing`

### Build log

```console
[esteban@burritosblues ~/dev/nixpkgs]$ nix-build -A pkgsCross.aarch64-multiplatform.syncthing
this derivation will be built:
  /nix/store/lw0qy5244dzx52pcqk8ypj32dln8y01h-syncthing-aarch64-unknown-linux-gnu-1.23.1.drv
building '/nix/store/lw0qy5244dzx52pcqk8ypj32dln8y01h-syncthing-aarch64-unknown-linux-gnu-1.23.1.drv'...
unpacking sources
unpacking source archive /nix/store/i73mijvcngwcmala38yr69mqf1ynvwjn-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
fork/exec /build/go-build2641113651/b001/exe/build: exec format error
error: builder for '/nix/store/lw0qy5244dzx52pcqk8ypj32dln8y01h-syncthing-aarch64-unknown-linux-gnu-1.23.1.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/i73mijvcngwcmala38yr69mqf1ynvwjn-source
       > source root is source
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > fork/exec /build/go-build2641113651/b001/exe/build: exec format error
       For full logs, run 'nix log /nix/store/lw0qy5244dzx52pcqk8ypj32dln8y01h-syncthing-aarch64-unknown-linux-gnu-1.23.1.drv'.
```

### Additional context

I tried to use GOARCH and GOOS environment variable but it didn't change anything to the error. My guess is that we are trying to run the created artefact but the building phase seems way to short compared to a local build without nix on the same machine

### Notify maintainers

@jokogr @peterhoeg @andrew-d 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.93, NixOS, 22.11 (Raccoon), 22.11.20230213.a45a891`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(esteban): `"nixpkgs"`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - nixpkgs: `/home/esteban/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216480
