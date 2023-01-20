From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cryptodev` cross-compilation fails
Date: Fri, 20 Jan 2023 01:50:12 +0000
Message-ID: <211695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211695
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

On an `x86_64-linux` machine with nixpkgs at 05a63d86da370b0b6c3b171caf19a99da6c2f7bb:
```shell
# works
nix build '.#linuxPackages_latest.cryptodev'

# broken
nix build '.#pkgsCross.aarch64-multiplatform.linuxPackages_latest.cryptodev'
nix build '.#pkgsCross.armv7l-hf-multiplatform.linuxPackages_latest.cryptodev'
```
### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/sil8nl8i6kdmgsj921dpz800445yq7km-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/4xw8n979xpivdc46a9ndcvyhwgif00hz-bash-5.1-p16/bin/bash
make -C /nix/store/6v2jynvkrqfjy76bgp6wc1849x4mmzkk-linux-aarch64-unknown-linux-gnu-6.1.3-dev/lib/modules/6.1.3/build M=/build/source modules
make[1]: Entering directory '/nix/store/6v2jynvkrqfjy76bgp6wc1849x4mmzkk-linux-aarch64-unknown-linux-gnu-6.1.3-dev/lib/modules/6.1.3/build'
/nix/store/6v2jynvkrqfjy76bgp6wc1849x4mmzkk-linux-aarch64-unknown-linux-gnu-6.1.3-dev/lib/modules/6.1.3/source/Makefile:768: /nix/store/6v2jynvkrqfjy76bgp6wc1849x4mmzkk-linux-aarch64-unknown-linux-gnu-6.1.3-dev/lib/modules/6.1.3/source/ar>
make[1]: *** No rule to make target '/nix/store/6v2jynvkrqfjy76bgp6wc1849x4mmzkk-linux-aarch64-unknown-linux-gnu-6.1.3-dev/lib/modules/6.1.3/source/arch/x86/Makefile'.  Stop.
make[1]: Leaving directory '/nix/store/6v2jynvkrqfjy76bgp6wc1849x4mmzkk-linux-aarch64-unknown-linux-gnu-6.1.3-dev/lib/modules/6.1.3/build'
make: *** [Makefile:27: build] Error 2
```
### Additional context

I'm trying to bisect this, but I haven't yet found a commit where cross-compilation works.

It also fails at these commits:

- 1a7c2f41c3bf6d7fd443e2453e7b840cdc413375 (`nixos-21.05-aarch64`)

### Notify maintainers

@fortuneteller2k @NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.15, NixOS, 22.11 (Raccoon), 22.11.20221224.dac57a4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(majiir): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211695
