From: "shashurup" <shashurup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lazpaint doesn't build
Date: Fri, 02 Dec 2022 12:11:58 +0000
Message-ID: <204100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204100
X-GitHub-Login: shashurup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build lazpaint

### Build log
```
/nix/store/fs6wwxcn6y2zlq21gz360hpkbzr8xhf3-fpc-3.2.2/lib/fpc/3.2.2/units/x86_64-linux/rtl/fgl.ppu:fgl.pp(955,1) Hint: (3124) Inlining disabled
/nix/store/fs6wwxcn6y2zlq21gz360hpkbzr8xhf3-fpc-3.2.2/lib/fpc/3.2.2/units/x86_64-linux/rtl/fgl.ppu:fgl.pp(997,1) Hint: (3123) "inherited" not yet supported inside inline procedure/function
/nix/store/fs6wwxcn6y2zlq21gz360hpkbzr8xhf3-fpc-3.2.2/lib/fpc/3.2.2/units/x86_64-linux/rtl/fgl.ppu:fgl.pp(997,1) Hint: (3124) Inlining disabled
/nix/store/fs6wwxcn6y2zlq21gz360hpkbzr8xhf3-fpc-3.2.2/lib/fpc/3.2.2/units/x86_64-linux/rtl/fgl.ppu:fgl.pp(1023,7) Note: (6058) Call to subroutine "function TFPGList<UFileSystem.TFileInfo>.Add(const Item:TFileInfo):LongInt;" marked as inline is not inlined
/nix/store/fs6wwxcn6y2zlq21gz360hpkbzr8xhf3-fpc-3.2.2/lib/fpc/3.2.2/units/x86_64-linux/rtl/fgl.ppu:fgl.pp(1023,20) Note: (6058) Call to subroutine "function TFPGList<UFileSystem.TFileInfo>.Get(Index:LongInt):<record type>;" marked as inline is not inlined
/build/source/lazpaint/ufilesystem.pas(1053,26) Error: (5038) identifier idents no member "GetFilesInDir"
/build/source/lazpaint/ufilesystem.pas(1085,28) Error: (5038) identifier idents no member "GetFilesInDir"
ufilesystem.pas(1201) Fatal: (10026) There were 2 errors compiling module, stopping
Fatal: (1018) Compilation aborted
Error: /nix/store/fs6wwxcn6y2zlq21gz360hpkbzr8xhf3-fpc-3.2.2/bin/ppcx64 returned an error exitcode
Error: (lazarus) Compile Project, Mode: Release, Target: release/bin/lazpaint: stopped with exit code 1
Error: (lazbuild) failed compiling of project /build/source/lazpaint/lazpaint.lpi
error: builder for '/nix/store/7pdy8wvbcv8j2lq04s10x00fjbnar1m4-lazpaint-7.1.5.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/s2yip9ywmmw7jvydn2wssvi4g1h5p7bb-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z8ig4j1l54kqxzk9jz0zindnqi71f3sl-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xd57j8j0cbm3z5gdznw4a43vba22yj3a-nixos-system-minipc-22.11.466.596a8e828c5.drv' failed to build
```
### Additional context
It looks like build input lazarus was updated and the old 7.1.5 isn't compatible with the new version.

### Notify maintainers

### Metadata
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/2r4gr92p49kpx48s0hxxxv04cqbx4d6c-bash-interactive-5.1-p16-dev
copying path '/nix/store/2r4gr92p49kpx48s0hxxxv04cqbx4d6c-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.05 (Quokka), 22.05.4338.695b3515251`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-22.11"`
 - channels(georgy): `"unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.05 (Quokka), 22.05.4338.695b3515251`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-22.11"`
 - channels(georgy): `"unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204100
