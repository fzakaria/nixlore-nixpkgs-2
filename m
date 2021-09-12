From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia driver build failure on 5.14.1
Date: Sun, 12 Sep 2021 09:12:44 +0000
Message-ID: <137507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137507
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvidia build failure on 5.14.1 kernel using pkgs.linuxPackages_latest.nvidia_x11
Numerous compiler errors while building:

```
make[3]: *** [/nix/store/ld479n8nmwsr7x3p2ayg70r527aaqhpc-linux-5.14.1-dev/lib/modules/5.14.1/source/scripts/Makefile.build:271: /build/kernel/nvidia/nv-dma.o] Error 1
In file included from /build/kernel/common/inc/nv-linux.h:25,
                 from /build/kernel/nvidia/nv-vm.c:13:
/build/kernel/common/inc/nv-time.h: In function 'nv_sleep_ms':
/build/kernel/common/inc/nv-time.h:217:18: error: 'struct task_struct' has no member named 'state'; did you mean '__state'?
  217 |         current->state = TASK_INTERRUPTIBLE;
      |                  ^~~~~
      |                  __state
make[3]: *** [/nix/store/ld479n8nmwsr7x3p2ayg70r527aaqhpc-linux-5.14.1-dev/lib/modules/5.14.1/source/scripts/Makefile.build:271: /build/kernel/nvidia/nv.o] Error 1
make[3]: *** [/nix/store/ld479n8nmwsr7x3p2ayg70r527aaqhpc-linux-5.14.1-dev/lib/modules/5.14.1/source/scripts/Makefile.build:271: /build/kernel/nvidia/nv-vm.o] Error 1
make[2]: *** [/nix/store/ld479n8nmwsr7x3p2ayg70r527aaqhpc-linux-5.14.1-dev/lib/modules/5.14.1/source/Makefile:1851: /build/kernel] Error 2

```

### Metadata
```nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.12, NixOS, 21.05.2734.74d017edb67 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3021.8b0b81dab17, home-manager-20.09, nixos-hardware, nixos-unstable-21.11pre313915.bbbe2b35f73"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137507
