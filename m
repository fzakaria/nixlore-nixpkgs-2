From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord can't find libffmpeg.so
Date: Fri, 20 Nov 2020 02:33:55 +0000
Message-ID: <104340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104340
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Discord fails to find `libffmpeg.so`:
```
[leo60228@leotop:~]$ Discord
/nix/store/m0wfcq5cmjp8admq06bv1vq9d5dkpcla-discord-0.0.12/bin/Discord: error while loading shared libraries: libffmpeg.so: cannot open shared object file: No such file or directory
```
Adding what seems to be the correct `libffmpeg.so` to `LD_LIBRARY_PATH` works.
```
[leo60228@leotop:~]$ LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$(dirname $(which Discord))/../opt/Discord/ Discord
Discord 0.0.12
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install `discord`
2. Start `Discord`

**Expected behavior**
I expect Discord to find its libraries.

**Additional context**
It would be very strange if I was the first person to encounter this, so I'm *assuming* that it's an issue with my system. However, all indications I can find point to this being a Nixpkgs bug, so I'm reporting it here.
Note that I'm using Nixpkgs via its flake. I can reproduce this issue using the `github:NixOS/nixpkgs/nixos-20.09` flakes (used for NixOS) and `nixpkgs/master` flakes, as well as from a local Nixpkgs checkout and a non-flake command like `nix-shell -I nixpkgs=. -p discord`.

**Notify maintainers**
@ldesgoui @MP2E @tadeokondrak 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75, NixOS, 20.09.20201118.58f9c4c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(root): `""`
 - channels(leo60228): `""`
 - nixpkgs: `/nix/store/5c45nyf2kwjq40lz4nfycwkhjwg21rhn-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: discord discord-ptb
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104340
