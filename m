From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python38Packages.meson
Date: Fri, 24 Feb 2023 23:08:36 +0000
Message-ID: <218108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218108
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python38Packages.meson`

### Build log

[python38Packages.meson.log](https://github.com/NixOS/nixpkgs/files/10829336/python38Packages.meson.log)
```
[1/2] Compiling C object ext/tachyon.so.p/tachyon_module.c.o
FAILED: ext/tachyon.so.p/tachyon_module.c.o 
gcc -Iext/tachyon.so.p -Iext '-I../test cases/python3/2 extmodule/ext' -I/nix/store/jb43gwp472xqwggcwjdvnc4lj26f8x6a-python3-3.8.16/include/python3.8 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -O3 -fPIC -MD -MQ ext/tachyon.so.p/tachyon_module.c.o -MF ext/tachyon.so.p/tachyon_module.c.o.d -o ext/tachyon.so.p/tachyon_module.c.o -c '../test cases/python3/2 extmodule/ext/tachyon_module.c'
In file included from ../test cases/python3/2 extmodule/ext/tachyon_module.c:19:
/nix/store/jb43gwp472xqwggcwjdvnc4lj26f8x6a-python3-3.8.16/include/python3.8/Python.h:44:10: fatal error: crypt.h: No such file or directory
   44 | #include <crypt.h>
      |          ^~~~~~~~~
compilation terminated.
```
### Additional context

Happens on master (commit ee18200c318e7d62f7bdad3a9593b129d251e0db) and unstable (988cc958c57ce4350ec248d2d53087777f9e1949).

### Notify maintainers

@jtojnar @brandonedens @AndersonTorres

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89-xanmod1, NixOS, 22.11 (Raccoon), 22.11.2523.1b82144edfc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218108
