From: "Siroj42" <Siroj42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsCross.armv7l-hf-multiplatform.fail2ban`
Date: Wed, 12 Jul 2023 18:58:29 +0000
Message-ID: <243132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243132
X-GitHub-Login: Siroj42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build <nixpkgs> -A pkgsCross.armv7l-hf-multiplatform.fail2ban` (qemu binfmt emulation must be enabled for armv7l-linux, otherwise a different error occurs when cross-compiling)

### Build log
```
(...)
error: output '/nix/store/7c0b10j95pcr7m0aq3f8c2jx3485m47m-fail2ban-1.0.2-armv7l-unknown-linux-gnueabihf' is not allowed to refer to the following paths:
         /nix/store/6jx4nc20v3cfphlbypqid30q41i5vh5x-python3-3.10.11
```
### Additional context

I originally came upon this error when trying to build a NixOS SD card image with the fail2ban service enabled. The issue is related to cross-compilation. I'm not an expert, but it looks like the cross-compiled `fail2ban` package tries to interact in some way with the host's x86_64 python package, which understandably isn't allowed, as that wouldn't work on the target system.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.30, NixOS, 23.11 (Tapir), 23.11.20230529.5e871d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(siroj42): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243132
