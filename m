From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird evaluation behavior with nvidia driver and broken kernels
Date: Tue, 16 May 2023 21:41:18 +0000
Message-ID: <232303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232303
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

So I've been noticing that whenever I update the nvidia driver it tries to build the `5.4` hardened kernel. The problem is that the `linuxKernel.packages.linux_5_4_hardened.kernel` package is marked as broken so it should be immediately bailing instead of trying to build.

The actual derivation that fails is the `kernel.configfile` package, but that dependency only exists through the marked-as-broken kernel package:
```console
❯ NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_BROKEN=1 nix why-depends --impure --derivation --all .#linuxKernel.packages.linux_5_4_hardened.nvidia_x11 .#linuxKernel.packages.linux_5_4_hardened.kernel.configfile
/nix/store/z1zijhaqkssvvl380nn6cidrm0z820ds-nvidia-x11-530.41.03-5.4.242.drv
└───/nix/store/i555hswsn8hyqdnniz2jpf1jbrpkc1k6-linux-5.4.242.drv
    └───/nix/store/bzy1kw1yp0vs9kj8q5c0rrcyhs3i2a8m-linux-config-5.4.242.drv
```

### Steps to reproduce

1. `NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#linuxKernel.packages.linux_5_4_hardened.nvidia_x11`
2. It then proceeds to build the `linux-config-5.4` package which errors out.

All the other kernel packages correctly bail because the kernel package is marked as broken, so I have no idea why the nvidia package is behaving this way.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1-zen1, NixOS, 23.05 (Stoat), 23.05.20230516.963006a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232303
