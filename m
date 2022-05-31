From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot rebuild NixOS with system76 kernel modules
Date: Tue, 31 May 2022 11:17:08 +0000
Message-ID: <175592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175592
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

On channels 22.05 and unstable, I cannot rebuild my configuration with `hardware.system76.kernel-modules.enable = true;`

### Build log
```
building the system configuration...
error: builder for '/nix/store/wvi23hy620m705x3mypz7bkdyw6vrxf0-system76-io-module-1.0.1-5.18.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from /build/source/system76-io.c:38:
       > At top level:
       > /build/source/system76-io_dev.c:272:12: error: 'io_dev_suspend' defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-function-Werror=unused-function8;;]
       >   272 | static int io_dev_suspend(struct io_dev * io_dev, u16 * value, int timeout) {
       >       |            ^~~~~~~~~~~~~~
       > cc1: all warnings being treated as errors
       > make[2]: *** [/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/source/scripts/Makefile.build:288: /build/source/system76-io.o] Error 1
       > make[1]: *** [/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/source/Makefile:1834: /build/source] Error 2
       > make[1]: Leaving directory '/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/build'
       > make: *** [Makefile:5: all] Error 2
       For full logs, run 'nix log /nix/store/wvi23hy620m705x3mypz7bkdyw6vrxf0-system76-io-module-1.0.1-5.18.drv'.
error: 1 dependencies of derivation '/nix/store/1i6zwf09hc889lb3a78zxpi1c8x8yy3c-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3r7mwclv11ba9iz6v8fgai1lgbng6rmy-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kav8bfxlaxlicwklig6v2aa99jb25anr-linux-5.18-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xvimg9l7bwsciwypggm3jp53s4w7sr3s-unit-systemd-udevd.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6ifcns4ac8zr3gkjsw5dakkrchf8xasi-nixos-system-oryx-22.05.20220530.a634c8f.drv' failed to build
```

### Notify maintainers
@khumba 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.9, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175592
