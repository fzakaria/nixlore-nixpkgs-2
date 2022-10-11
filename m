From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: qemu does not build with vmnet support
Date: Tue, 11 Oct 2022 05:25:13 +0000
Message-ID: <195459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195459
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[vmnet.framework](https://developer.apple.com/documentation/vmnet) support [landed in qemu 7.1.0](https://gitlab.com/qemu-project/qemu/-/issues/465) and works on homebrew. Unfortunately we appear not to be exposing that interface during configuration.

### Steps To Reproduce
1. `nix build nixpkgs#qemu --print-build-logs`
2. see `qemu> Run-time dependency appleframeworks found: NO (tried framework)` and `qemu>     vmnet.framework support      : NO`
3. confirm `7.1.0` and no vmnet flags:
```
[user@system:~]$ qemu-system-x86_64 -version
QEMU emulator version 7.1.0
Copyright (c) 2003-2022 Fabrice Bellard and the QEMU Project developers
[user@system:~]$ qemu-system-x86_64 -help | grep vmnet

```

### Expected behavior
two `YES`s and runtime support for `-netdev vmnet-*` flags

### Additional context
while I think it is unrelated, since this is failing during configuration before enable flags are processed, homebrew passes different configuration flags than we do, specifically, they add these:
```
          --enable-capstone
          --enable-curses
          --enable-libssh
          --enable-slirp=system
          --enable-vde
          --enable-virtfs
          --enable-zstd
          --extra-cflags=-DNCURSES_WIDECHAR=1
```

### Notify maintainers
@edolstra @alyssais

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(user): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195459
