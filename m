From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: efivar fails to cross compile to aarch64 due to wrong file format
Date: Sun, 20 Nov 2022 23:35:48 +0000
Message-ID: <202109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202109
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build efivar for aarch64-linux

### Build log
```
/nix/store/7i81kv95ixxfrzxl9zjklva52xjh1wim-aarch64-unknown-linux-gnu-binutils-2.39/bin/aarch64-unknown-linux-gnu-ld: util.o: Relocations in generic ELF (EM: 62)
/nix/store/7i81kv95ixxfrzxl9zjklva52xjh1wim-aarch64-unknown-linux-gnu-binutils-2.39/bin/aarch64-unknown-linux-gnu-ld: util.o: Relocations in generic ELF (EM: 62)
/nix/store/7i81kv95ixxfrzxl9zjklva52xjh1wim-aarch64-unknown-linux-gnu-binutils-2.39/bin/aarch64-unknown-linux-gnu-ld: util.o: error adding symbols: file in wrong format
collect2: error: ld returned 1 exit status
make[1]: *** [/build/source/src/include/rules.mk:39: libefisec.so] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:14: all] Error 2
```

### Additional context
Occurs when building `nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix` with branch `nixos-unstable `(52b2ac8ae18bbad4374ff0dd5aeee0fdf1aea739).

### Notify maintainers
@anthonyroussel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.3848.c132d0837df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(ross): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202109
