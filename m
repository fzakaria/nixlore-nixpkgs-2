From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xone
Date: Mon, 15 May 2023 01:58:30 +0000
Message-ID: <231958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231958
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *xone*

### Build log

```
error: builder for '/nix/store/hicl4zc0sy06b9asv2a6hsrji3pj4vp6-xone-0.3.drv' failed with exit code 2;
       last 10 log lines:
       >   CC [M]  /build/source/transport/mt76.o
       >   LD [M]  /build/source/xone-dongle.o
       >   CC [M]  /build/source/bus/bus.o
       > /build/source/bus/bus.c:91:19: error: initialization of 'int (*)(const struct device *, struct kobj_uevent_env *)' from incompatible pointer type 'int (*)(struct device *, struct kobj_uevent_env *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
       >    91 |         .uevent = gip_client_uevent,
       >       |                   ^~~~~~~~~~~~~~~~~
       > /build/source/bus/bus.c:91:19: note: (near initialization for 'gip_client_type.uevent')
       > cc1: some warnings being treated as errors
       > make[1]: *** [/nix/store/q69zf8bq13qcl56gs6npij9vsraqnlfd-linux-6.3.1-dev/lib/modules/6.3.1-xanmod1/source/scripts/Makefile.build:252: /build/source/bus/bus.o] Error 1
       > make: *** [/nix/store/q69zf8bq13qcl56gs6npij9vsraqnlfd-linux-6.3.1-dev/lib/modules/6.3.1-xanmod1/source/Makefile:2180: /build/source] Error 2
       For full logs, run 'nix log /nix/store/hicl4zc0sy06b9asv2a6hsrji3pj4vp6-xone-0.3.drv'.
error: 1 dependencies of derivation '/nix/store/kjvmzz14ghb0mr4pylw74mjfrf1hw44n-kernel-modules.drv' failed to build
```

### Notify maintainers

@rhysmdnz

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.12-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230506.897876e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/etc/nix/flake-channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231958
