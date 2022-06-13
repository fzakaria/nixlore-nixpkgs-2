From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broadcom_sta fails to build (again), this time on kernel 5.18
Date: Mon, 13 Jun 2022 07:16:39 +0000
Message-ID: <177480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177480
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building `broadcom_sta` fails when rebuilding system configuration.

### Steps To Reproduce
`boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];`

### Expected behavior
System configuration should build successfully with `broadcom_sta` on kernel 5.18

### Screenshots
```console
error: builder for '/nix/store/3l77sqnp25rbd727ls9qw330662yxqf8-broadcom-sta-6.30.223.271-5.18.drv' failed with exit code 2;
       last 10 log lines:
       >                  from /build/broadcom-sta/src/include/linuxver.h:65,
       >                  from /build/broadcom-sta/src/shared/linux_osl.c:25:
       > /nix/store/y2pixjhy3229031iw0622aqa3xd5hv8v-linux-5.18-dev/lib/modules/5.18.0/source/include/linux/fs.h:2868:59: note: expected 'loff_t *' {aka 'long long int *'} but argument is of type 'int'
       >  2868 | extern ssize_t kernel_read(struct file *, void *, size_t, loff_t *);
       >       |                                                           ^~~~~~~~
       > cc1: all warnings being treated as errors
       > make[2]: *** [/nix/store/y2pixjhy3229031iw0622aqa3xd5hv8v-linux-5.18-dev/lib/modules/5.18.0/source/scripts/Makefile.build:288: /build/broadcom-sta/src/shared/linux_osl.o] Error 1
       > make[1]: *** [/nix/store/y2pixjhy3229031iw0622aqa3xd5hv8v-linux-5.18-dev/lib/modules/5.18.0/source/Makefile:1834: /build/broadcom-sta] Error 2
       > make[1]: Leaving directory '/nix/store/y2pixjhy3229031iw0622aqa3xd5hv8v-linux-5.18-dev/lib/modules/5.18.0/build'
       > make: *** [Makefile:161: all] Error 2
       For full logs, run 'nix log /nix/store/3l77sqnp25rbd727ls9qw330662yxqf8-broadcom-sta-6.30.223.271-5.18.drv'.
error: 1 dependencies of derivation '/nix/store/b01rk5j31zzn65lhcn95666lmxdsxk8s-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ys12wvydazhl8cq07pw2vhcrb197lqz4-linux-5.18-modules.drv' failed to build
```

### Notify maintainers
There are no current maintainers. 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.9, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"home-manager-21.05, nixos-21.05.4014.96ded94eb0a"`
 - channels(ap): `"home-manager-21.05"`
 - nixpkgs: `/nix/store/bkyq4j9w77195vh6irn4a1bd6ilcn2nb-source`
 ```

### Additional remarks

This appears to be a repetition of #166035

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177480
