From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evdi broken with linux 6.0
Date: Wed, 09 Nov 2022 17:49:09 +0000
Message-ID: <200414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200414
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

```nix
boot.kernelPackages = pkgs.linuxPackages_6_0;
services.xserver.videoDrivers = [ "modesetting" "displaylink" ];
```

### Build log
```
error: builder for '/nix/store/pzmj5xfl0pb4f9f3d1lc9ylvdkr41kc6-evdi-1.12.0.drv' failed with exit code 2;
       last 10 log lines:
       >  1060 |         drm_framebuffer_get(&efb->base);
       >       |         ^~~~~~~~~~~~~~~~~~~
       > make[3]: *** [/nix/store/5vjwh5n4a6ajcdg5sbmx9xpijzk0lvn4-linux-6.0.7-dev/lib/modules/6.0.7/source/scripts/Makefile.build:249: /build/source/module/evdi_fb.o] Error 1
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/5vjwh5n4a6ajcdg5sbmx9xpijzk0lvn4-linux-6.0.7-dev/lib/modules/6.0.7/source/scripts/Makefile.build:249: /build/source/module/evdi_painter.o] Error 1
       > make[2]: *** [/nix/store/5vjwh5n4a6ajcdg5sbmx9xpijzk0lvn4-linux-6.0.7-dev/lib/modules/6.0.7/source/Makefile:1852: /build/source/module] Error 2
       > make[2]: Leaving directory '/nix/store/5vjwh5n4a6ajcdg5sbmx9xpijzk0lvn4-linux-6.0.7-dev/lib/modules/6.0.7/build'
       > make[1]: *** [Makefile:81: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:8: all] Error 2
       For full logs, run 'nix log /nix/store/pzmj5xfl0pb4f9f3d1lc9ylvdkr41kc6-evdi-1.12.0.drv'.
error: 1 dependencies of derivation '/nix/store/49lczfqfpp17y4vmpr04pkss0cwrb4pf-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q6p42l3r50xv4jphgpd9bx81y32r7m6y-linux-6.0.7-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pw5f02p73pvpj03a60pm0iysl88csdmn-nixos-system-Ryan-Laptop-22.11.20221108.0932685.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zs7ma4qvymdrb999cqk1hyqpziadb0yc-nixops-machines.drv' failed to build
```

### Additional context

### Notify maintainers
@eyjhb

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.16, NixOS, 22.11 (Raccoon), 22.11.20221031.d40fea9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/mrpx61vyrmhqhr2ms9svscyc1h523gf1-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200414
