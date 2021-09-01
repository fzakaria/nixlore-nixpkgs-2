From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddcci-driver: Module ddcci not found
Date: Wed, 01 Sep 2021 23:46:20 +0000
Message-ID: <136425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136425
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing `linuxPackages.ddcci-driver`, the `ddcci` module cannot be loaded.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `linuxPackages.ddcci-driver`
2. Run `modprobe ddcci` with appropriate privileges
3. Output: 
```
modprobe: FATAL: Module ddcci not found in directory /run/current-system/kernel-modules/lib/modules/5.10.60
```

### Expected behavior
Module should be loadable.

### Additional context
After installing, I have these paths:
```
/nix/store/ni54gw7vhlz56jqzjjhpj8j79a9vp7by-ddcci-driver-5.10.60-0.3.3
├── include
│   └── linux
│       └── ddcci.h
└── lib
    └── modules
        └── 5.10.60
            └── extra
                ├── ddcci-backlight.ko
                └── ddcci.ko
```

Both of those .ko files appear to end up at `/run/current-system/sw/lib/modules/5.10.60/extra/`. This seems to be the wrong place though; my other modules seem to be in `/run/current-system/kernel-modules/lib/modules/5.10.60/kernel/`, which has modules in subdirectories, like `arch/x86/crypto/des3_ede-x86_64.ko.xz` and `drivers/vdpa/vdpa.ko.xz`. They're all xz-compressed like that.

As an aside, this package appears to be out of date; upstream released 0.4.1 a couple weeks ago.

### Notify maintainers
@bricewge 

### Metadata
```console
[arob@icarus:/run/current-system]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre311431.88226ea038e, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136425
