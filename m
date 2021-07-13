From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc-riscv64-unknown-linux-gnu build failure
Date: Tue, 13 Jul 2021 18:04:27 +0000
Message-ID: <130121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130121
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
glibc-riscv64-unknown-linux-gnu fails to build with the following linker error:

```
...
/nix/store/d57ai5nz7rn4h179lq5bvkfcy8gmfnr6-riscv64-unknown-linux-gnu-binutils-2.35.1/bin/riscv64-unknown-linux-gnu-ld: /build/build/libc.a(dl-reloc-static-pie.o): in function `_dl_relocate_static_pie':
```

**To Reproduce**
Steps to reproduce the behavior:
1. import current cross packages:
```
riscCrossPkgs = import (fetchTarball {
    name = "nixpkgs-master-2021-07-13";
    url = "https://github.com/nixos/nixpkgs/archive/f082c435dd187f92b8423413dff9d0b11c7195f7.tar.gz";
    sha256 = "0mkq6isl96ls70593wqxkd9rx68zhi9qgr97jq1x88pvj2h68r7k";
  }) {
    crossSystem = {
      config = "riscv64-unknown-linux-gnu";
    };
  };
```
2. Use this pkgs and try to get glibc: `riscCrossPkgs.glibc`

**Notify maintainers**
I'm not sure who is the correct person to notify. @shlevy You seem to have done a bit of riscv stuff :). Sorry to bother you with this but please tag the appropriate person if you know who it is. 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.8, NixOS, 21.05pre271938.c7d0dbe094c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(rowan.goemans): `""`
 - channels(root): `"nixos-21.05pre279012.ad47284f8b0, nixos-hardware, stable-20.09.3654.3a8a85da229"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
Basically everything that depends on riscv cross compilation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130121
