From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Networkd: bash: Argument list too long
Date: Tue, 08 Sep 2020 21:13:43 +0000
Message-ID: <97475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97475
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nixos-rebuild fails when using networkd and configuring 80,000 IPs.

```
[root@zigzag:~]# nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/mh7j0w59xavahswpjy6bx2n61saphckz-unit-40-enp4s0.network.drv
  /nix/store/b0mx4q784sw6fdnxi1jhz5knkb54bwlz-unit-systemd-networkd.service.drv
  /nix/store/08l3a1jw1aisfa9jlafascpcz3yaxcv0-system-units.drv
  /nix/store/b6glqimwsrxf79cfgpnzzxmp5gf13z3v-etc.drv
  /nix/store/1lkdfcbdkdpr37kd49cc2z0x956kiap1-nixos-system-zigzag-19.09.2520.289466dd6a1.drv
building '/nix/store/mh7j0w59xavahswpjy6bx2n61saphckz-unit-40-enp4s0.network.drv'...
while setting up the build environment: executing '/nix/store/rm1hz1lybxangc8sdl7xvzs5dcvigvf7-bash-4.4-p23/bin/bash': Argument list too long
builder for '/nix/store/mh7j0w59xavahswpjy6bx2n61saphckz-unit-40-enp4s0.network.drv' failed with exit code 1
cannot build derivation '/nix/store/b6glqimwsrxf79cfgpnzzxmp5gf13z3v-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1lkdfcbdkdpr37kd49cc2z0x956kiap1-nixos-system-zigzag-19.09.2520.289466dd6a1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1lkdfcbdkdpr37kd49cc2z0x956kiap1-nixos-system-zigzag-19.09.2520.289466dd6a1.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nixos-rebuild switch`

**Expected behavior**
nixos-rebuild not failing

**Additional context**
Here is the full configuration: https://codeberg.org/davidak/nixos-config/src/commit/c05741e2335a658051347e65ca8d76660687603b/machines/zigzag/configuration.nix#L37

**Notify maintainers**
@datafoo @flokli @Mic92 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.116, NixOS, 19.09.2520.289466dd6a1 (Loris)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2520.289466dd6a1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: networking
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97475
