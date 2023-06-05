From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Browserpass native binary doesn't work
Date: Mon, 05 Jun 2023 11:18:48 +0000
Message-ID: <236074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236074
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After switching the 23.05 I realized the browserpass extension giving a generic error on firefox:
```
An unexpected error occurred
```
Yet no visible details on neither console log, nor on journal.

Turns out the binary built via [this](https://github.com/NixOS/nixpkgs/blob/be1280ceea8d4b3cd699d7b65007c3aa0898a329/pkgs/tools/security/browserpass/default.nix) doesn't work correctly.
```
~> /nix/store/bfjdzswkw0x8snmdzjpss3f9q6pjff24-browserpass-3.1.0/bin/browserpass
/nix/store/bfjdzswkw0x8snmdzjpss3f9q6pjff24-browserpass-3.1.0/bin/browserpass: line 9: /nix/store/bfjdzswkw0x8snmdzjpss3f9q6pjff24-browserpass-3.1.0/bin/.browserpass-wrapped: cannot execute: required file not found

~> /nix/store/bfjdzswkw0x8snmdzjpss3f9q6pjff24-browserpass-3.1.0/bin/.browserpass-wrapped
zsh: no such file or directory: /nix/store/bfjdzswkw0x8snmdzjpss3f9q6pjff24-browserpass-3.1.0/bin/.browserpass-wrapped

~> file /nix/store/bfjdzswkw0x8snmdzjpss3f9q6pjff24-browserpass-3.1.0/bin/.browserpass-wrapped
/nix/store/bfjdzswkw0x8snmdzjpss3f9q6pjff24-browserpass-3.1.0/bin/.browserpass-wrapped: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, Go BuildID=8LVw1JZFOeih4T3dtZvR/Baw78YUx4KpCoEt_cbuG/U7WYov3T1_kl4UC04TTA/mObpBzHeVTJPO7TiqsW8, not stripped
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. enable browserpass native extension for firefox
2. ...
3. ...

### Expected behavior
Overriding the package to use 22.11's nixpkgs seems to make it work again

### Screenshots
n/a

### Additional context
A bit more detail [on element](https://matrix.to/#/!YllBCgVdcoakoavZvX:rycee.net/$9Lvr5mLSESKLhCbkHdYJUb0k1Sg_KN8TMpvCKKGeYzM?via=matrix.org&via=tchncs.de&via=envs.net)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.05 (Stoat), 23.05.533.c37ca420157`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(gurkan): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236074
