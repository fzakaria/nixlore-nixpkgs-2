From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails: error: attribute 'name' missing
Date: Sun, 26 Dec 2021 23:46:29 +0000
Message-ID: <152294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152294
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Wall of text https://gist.github.com/davidak/add525b5aeb38e852918d4fa4db38e1e

Seem to be related to `services.cpupower-gui` which is not used anymore in my config. My config is not referenced at all in the error, only nixpkgs code.

### Steps To Reproduce

Maybe reproducible with

1. add `services.cpupower-gui.enable = true;` to config
2. `nixos-rebuild switch`
3. remove `services.cpupower-gui.enable = true;`
4. `nixos-rebuild switch`

### Expected behavior
`nixos-rebuild switch` should work without errors

### Additional context
When trying to rebuild from unstable channel, the error formatting is nicer, but i still get the same cryptic error:

```
error: attribute 'name' missing

       at /nix/store/2wcwa3hszhxkh68glwx4479n27gf3kcs-nixos-22.05pre340469.cb372c3b888/nixos/pkgs/servers/x11/xorg/overrides.nix:628:69:

          627|             meta.platforms = lib.platforms.unix;
          628|         } else throw "unsupported xorg abiCompat ${abiCompat} for ${attrs_passed.name}";
             |                                                                     ^
          629|
```

full trace: https://gist.github.com/davidak/d95d04ce61bce111635a366e47f7f93b

also broken in:

- nixpkgs-21.11pre334139.1bd4bbd49be
- nixpkgs-21.11pre334461.982457a29a0
- nixpkgs-21.11pre334639.9ab7d12287c
- nixpkgs-21.11pre334684.1158f346391
- nixpkgs-21.11pre333896.a640d8394f3
- nixpkgs-21.11pre333771.8e6b3914626
- nixpkgs-21.11pre325514.a4bf4434570

### Notify maintainers
@unode

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.10, NixOS, 21.11 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.334797.6979c0e49bb, nixos-hardware, nixos-unstable-22.05pre340469.cb372c3b888"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152294
