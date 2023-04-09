From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rtl8821cu does not build on nixos-22.11
Date: Sun, 09 Apr 2023 10:54:53 +0000
Message-ID: <225404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225404
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`rtl8821cu` does not build on nixos-22.11 using `linuxPackages_latest`.

```
/build/source/os_dep/osdep_service.c: In function 'rtw_random32':
/build/source/os_dep/osdep_service.c:2918:16: error: implicit declaration of function 'prandom_u32'; did you mean 'get_random_u32'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
 2918 |         return prandom_u32();
      |                ^~~~~~~~~~~
      |                get_random_u32
/build/source/os_dep/linux/os_intfs.c: In function 'rtw_os_ndev_register':
/build/source/os_dep/linux/os_intfs.c:2151:9: error: too many arguments to function 'netif_napi_add'
 2151 |         netif_napi_add(ndev, &adapter->napi, rtw_recv_napi_poll, RTL_NAPI_WEIGHT);
      |         ^~~~~~~~~~~~~~
In file included from /build/source/include/osdep_service_linux.h:31,
                 from /build/source/include/osdep_service.h:54,
                 from /build/source/include/drv_types.h:27,
                 from /build/source/os_dep/linux/os_intfs.c:17:
/nix/store/knb2aims9l1jp7n9l75fjb54sd0h0ckf-linux-6.2.10-dev/lib/modules/6.2.10/source/include/linux/netdevice.h:2588:1: note: declared here
 2588 | netif_napi_add(struct net_device *dev, struct napi_struct *napi,
      | ^~~~~~~~~~~~~~
make[2]: *** [/nix/store/knb2aims9l1jp7n9l75fjb54sd0h0ckf-linux-6.2.10-dev/lib/modules/6.2.10/source/scripts/Makefile.build:252: /build/source/os_dep/linux/os_intfs.o] Error 1
make[2]: *** Waiting for unfinished jobs....
cc1: some warnings being treated as errors
make[2]: *** [/nix/store/knb2aims9l1jp7n9l75fjb54sd0h0ckf-linux-6.2.10-dev/lib/modules/6.2.10/source/scripts/Makefile.build:252: /build/source/os_dep/osdep_service.o] Error 1
make[1]: *** [/nix/store/knb2aims9l1jp7n9l75fjb54sd0h0ckf-linux-6.2.10-dev/lib/modules/6.2.10/source/Makefile:2021: /build/source] Error 2
make[1]: Leaving directory '/nix/store/knb2aims9l1jp7n9l75fjb54sd0h0ckf-linux-6.2.10-dev/lib/modules/6.2.10/build'
make: *** [Makefile:2498: modules] Error 2
error: builder for '/nix/store/ifciy7nzm2g04s3mnpvmp7hvqf5v5fam-rtl8821cu-6.2.10-unstable-2022-05-07.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/pn0yc47bslwil1b0yw8myp49cy18x0xs-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yjr2cik6x6n65j04ngqfq91wqycs0i0r-linux-6.2.10-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fld14988sd0pry76riwzpcgl34f569j7-nixos-system-xxx-22.11.3567.0040164e473.drv' failed to build
```



### Steps to reproduce

```
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.extraModulePackages = [ config.boot.kernelPackages.rtl8821cu ];
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.9, NixOS, 22.11 (Raccoon), 22.11.3567.0040164e473`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225404
