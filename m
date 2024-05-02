From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 02 May 2024 15:51:00 +0000
Message-ID: <225743.c2090864080@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2090864080
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting failure with kernel 6.8.7

I tried https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1916499267 and it built after a long while only when `hardware.ipu6.enable = false;`, but webcam still isn't detected.

* ThinkPad X1 Carbon Gen 11 (21HMCT01WW)
* CPU: 13th Gen Intel i370P (20)
* NixOS 24.05pre-git (Uakari) x86

If I enable `ipu6`, it fails to build.

Build log
```console
ipu6-drivers-unstable> cc1: some warnings being treated as errors
ipu6-drivers-unstable>   LD [M]  /build/source/drivers/media/pci/intel/ipu6/intel-ipu6.o
ipu6-drivers-unstable> make[5]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-isys.o] Error 1
ipu6-drivers-unstable> make[5]: *** Waiting for unfinished jobs....
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-psys.c: In function 'ipu_psys_probe':
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-psys.c:1650:9: error: implicit declaration of function 'strlcpy'; did you mean 'strscpy'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
ipu6-drivers-unstable>  1650 |         strlcpy(psys->caps.dev_model, IPU_MEDIA_DEV_MODEL_NAME,
ipu6-drivers-unstable>       |         ^~~~~~~
ipu6-drivers-unstable>       |         strscpy
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-video.c: In function 'ipu_isys_vidioc_querycap':
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-video.c:362:9: error: implicit declaration of function 'strlcpy'; did you mean 'strscpy'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
ipu6-drivers-unstable>   362 |         strlcpy(cap->driver, IPU_ISYS_NAME, sizeof(cap->driver));
ipu6-drivers-unstable>       |         ^~~~~~~
ipu6-drivers-unstable>       |         strscpy
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c: In function '__ipu_isys_get_ffmt':
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:166:24: error: implicit declaration of function 'v4l2_subdev_get_try_format'; did you mean 'v4l2_subdev_get_fmt'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
copying 0 paths...
ipu6-drivers-unstable>   166 |                 return v4l2_subdev_get_try_format(sd, state, pad);
ipu6-drivers-unstable>       |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable>       |                        v4l2_subdev_get_fmt
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:166:24: warning: returning 'int' from a function with return type 'struct v4l2_mbus_framefmt *' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   166 |                 return v4l2_subdev_get_try_format(sd, state, pad);
ipu6-drivers-unstable>       |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c: In function '__ipu_isys_get_selection':
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:204:32: error: implicit declaration of function 'v4l2_subdev_get_try_crop'; did you mean 'v4l2_subdev_state_get_crop'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
ipu6-drivers-unstable>   204 |                         return v4l2_subdev_get_try_crop(sd, state, pad);
ipu6-drivers-unstable>       |                                ^~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable>       |                                v4l2_subdev_state_get_crop
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:204:32: warning: returning 'int' from a function with return type 'struct v4l2_rect *' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   204 |                         return v4l2_subdev_get_try_crop(sd, state, pad);
ipu6-drivers-unstable>       |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
copying path '/nix/store/v8wnkb2j6105fkjg3yphh8wz5ngkwqz7-v4l2loopback-0.12.7-unstable-2024-02-12-6.8.7' from 'ssh-ng://nix-ssh@garnix3'...
copying 1 paths...
copying path '/nix/store/vdih507k21fq9lx51rwr0l2zzrrb6wz8-source' from 'ssh-ng://nix-ssh@garnix3'...
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:206:32: error: implicit declaration of function 'v4l2_subdev_get_try_compose'; did you mean 'v4l2_subdev_state_get_compose'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
ipu6-drivers-unstable>   206 |                         return v4l2_subdev_get_try_compose(sd, state, pad);
ipu6-drivers-unstable>       |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable>       |                                v4l2_subdev_state_get_compose
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:206:32: warning: returning 'int' from a function with return type 'struct v4l2_rect *' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   206 |                         return v4l2_subdev_get_try_compose(sd, state, pad);
ipu6-drivers-unstable>       |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c: In function 'ipu_isys_subdev_open':
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:760:25: warning: initialization of 'struct v4l2_mbus_framefmt *' from 'int' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   760 |                         v4l2_subdev_get_try_format(sd, fh->state, i);
ipu6-drivers-unstable>       |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:762:25: warning: initialization of 'struct v4l2_rect *' from 'int' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   762 |                         v4l2_subdev_get_try_crop(sd, fh->state, i);
building '/nix/store/hvbdi05b7wvjp4v53z50anjpp2sl11yc-unit-systemd-udevd.service.drv'...
copying 1 paths...
copying path '/nix/store/7zszw553s9zfk7slvn1r4yj16rskqz7x-unit-systemd-udevd.service' from 'ssh-ng://nix-ssh@garnix2'...
ipu6-drivers-unstable>       |                         ^~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:764:25: warning: initialization of 'struct v4l2_rect *' from 'int' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   764 |                         v4l2_subdev_get_try_compose(sd, fh->state, i);
ipu6-drivers-unstable>       |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> cc1: some warnings being treated as errors
ipu6-drivers-unstable> make[5]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-psys.o] Error 1
ipu6-drivers-unstable> cc1: some warnings being treated as errors
ipu6-drivers-unstable> make[5]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.o] Error 1
ipu6-drivers-unstable> cc1: some warnings being treated as errors
ipu6-drivers-unstable> make[5]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-video.o] Error 1
ipu6-drivers-unstable> make[4]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:481: /build/source/drivers/media/pci/intel/ipu6] Error 2
ipu6-drivers-unstable> make[3]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:481: /build/source/drivers/media/pci/intel] Error 2
ipu6-drivers-unstable> make[2]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/Makefile:1921: /build/source] Error 2
ipu6-drivers-unstable> make[1]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/Makefile:240: __sub-make] Error 2
ipu6-drivers-unstable> make[1]: Leaving directory '/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/build'
ipu6-drivers-unstable> make: *** [Makefile:78: all] Error 2
error: build of '/nix/store/2bxy0p318w3v156rncpxaryq9wgacq53-ipu6-drivers-unstable-2023-11-24.drv' on 'ssh-ng://nix-ssh@garnix3' failed: builder for '/nix/store/2bxy0p318w3v156rncpxaryq9wgacq53-ipu6-drivers-unstable-2023-11-24.drv' failed with exit code 2;
       last 10 log lines:
       > cc1: some warnings being treated as errors
       > make[5]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.o] Error 1
       > cc1: some warnings being treated as errors
       > make[5]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-video.o] Error 1
       > make[4]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:481: /build/source/drivers/media/pci/intel/ipu6] Error 2
       > make[3]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:481: /build/source/drivers/media/pci/intel] Error 2
       > make[2]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/Makefile:1921: /build/source] Error 2
       > make[1]: *** [/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/source/Makefile:240: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/krb5nm240s7d99ggs3y9s3lvxi5v3rl9-linux-6.8.7-dev/lib/modules/6.8.7/build'
       > make: *** [Makefile:78: all] Error 2
       For full logs, run 'nix log /nix/store/2bxy0p318w3v156rncpxaryq9wgacq53-ipu6-drivers-unstable-2023-11-24.drv'.
running post-build-hook '/nix/store/9fx0s4mij1hyyq9mj7dp79ksr40jr5vg-enqueue-package/bin/enqueue-package'...
error: builder for '/nix/store/2bxy0p318w3v156rncpxaryq9wgacq53-ipu6-drivers-unstable-2023-11-24.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/b2g8s13iskvvcaq85rbkhl16lm2j2hf7-linux-6.8.7-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2j1qxkd74vh1al2yvb4imr6z9kz98zgn-nixos-system-thinkpad-x1-24.05pre-git.drv' failed to build
```
I also tried https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1984955853 without success, fails to build too.

Build log
```console
ipu6-drivers-unstable>   CC [M]  /build/source/drivers/media/pci/intel/ipu6/ipu6ep-fw-resources.o
ipu6-drivers-unstable> cc1: some warnings being treated as errors
ipu6-drivers-unstable>   CC [M]  /build/source/drivers/media/pci/intel/ipu6/../ipu-fw-psys.o
ipu6-drivers-unstable> make[4]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/i2c/ov2740.o] Error 1
ipu6-drivers-unstable> make[3]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:481: /build/source/drivers/media/i2c] Error 2
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../cio2-bridge.c:471:5: warning: no previous prototype for 'cio2_bridge_init' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
ipu6-drivers-unstable>   471 | int cio2_bridge_init(struct pci_dev *cio2)
ipu6-drivers-unstable>       |     ^~~~~~~~~~~~~~~~
ipu6-drivers-unstable>   CC [M]  /build/source/drivers/media/pci/intel/ipu6/../ipu-psys-compat32.o
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys.c: In function 'isys_register_devices':
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys.c:979:9: error: implicit declaration of function 'strlcpy'; did you mean 'strscpy'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
ipu6-drivers-unstable>   979 |         strlcpy(isys->media_dev.model,
ipu6-drivers-unstable>       |         ^~~~~~~
ipu6-drivers-unstable>       |         strscpy
source> 100 5750k    0 5750k    0     0  6202k      0 --:--:-- --:--:-- --:--:-- 17.0M
source> unpacking source archive /build/10c214fea5560060d387fbd2fb8a1af329cb6232.tar.gz
copying path '/nix/store/p5misxx43bxx7qa312n33lbbjzf2wm6p-ipu6-camera-bins-unstable-2023-10-26' from 'https://cache.garnix.io'...
copying 1 paths...
copying path '/nix/store/x6c5xjyzzjshrgl4c3dzfmz8indjm2l4-source' from 'ssh-ng://nix-ssh@garnix4'...
ipu6-drivers-unstable>   LD [M]  /build/source/drivers/media/pci/intel/ipu6/intel-ipu6.o
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-psys.c: In function 'ipu_psys_probe':
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-psys.c:1650:9: error: implicit declaration of function 'strlcpy'; did you mean 'strscpy'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
ipu6-drivers-unstable>  1650 |         strlcpy(psys->caps.dev_model, IPU_MEDIA_DEV_MODEL_NAME,
ipu6-drivers-unstable>       |         ^~~~~~~
ipu6-drivers-unstable>       |         strscpy
ipu6-drivers-unstable> cc1: some warnings being treated as errors
ipu6-drivers-unstable> make[5]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-isys.o] Error 1
ipu6-drivers-unstable> make[5]: *** Waiting for unfinished jobs....
running post-build-hook '/nix/store/9fx0s4mij1hyyq9mj7dp79ksr40jr5vg-enqueue-package/bin/enqueue-package'...
building '/nix/store/xiw7gblw5n8r2zlcmk0nyzj29462d9g0-ivsc-firmware-unstable-2023-08-11.drv' on 'ssh-ng://nix-ssh@garnix4'...
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c: In function '__ipu_isys_get_ffmt':
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:166:24: error: implicit declaration of function 'v4l2_subdev_get_try_format'; did you mean 'v4l2_subdev_get_fmt'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
ipu6-drivers-unstable>   166 |                 return v4l2_subdev_get_try_format(sd, state, pad);
ipu6-drivers-unstable>       |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable>       |                        v4l2_subdev_get_fmt
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:166:24: warning: returning 'int' from a function with return type 'struct v4l2_mbus_framefmt *' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   166 |                 return v4l2_subdev_get_try_format(sd, state, pad);
ipu6-drivers-unstable>       |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-video.c: In function 'ipu_isys_vidioc_querycap':
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-video.c:362:9: error: implicit declaration of function 'strlcpy'; did you mean 'strscpy'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
ipu6-drivers-unstable>   362 |         strlcpy(cap->driver, IPU_ISYS_NAME, sizeof(cap->driver));
ipu6-drivers-unstable>       |         ^~~~~~~
ipu6-drivers-unstable>       |         strscpy
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c: In function '__ipu_isys_get_selection':
copying 0 paths...
building '/nix/store/kxl3crqwy1b4cym04as5naza7fk403m4-dbus-1.drv'...
copying 0 paths...
copying 0 paths...
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:204:32: error: implicit declaration of function 'v4l2_subdev_get_try_crop'; did you mean 'v4l2_subdev_state_get_crop'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
ipu6-drivers-unstable>   204 |                         return v4l2_subdev_get_try_crop(sd, state, pad);
ipu6-drivers-unstable>       |                                ^~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable>       |                                v4l2_subdev_state_get_crop
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:204:32: warning: returning 'int' from a function with return type 'struct v4l2_rect *' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   204 |                         return v4l2_subdev_get_try_crop(sd, state, pad);
ipu6-drivers-unstable>       |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:206:32: error: implicit declaration of function 'v4l2_subdev_get_try_compose'; did you mean 'v4l2_subdev_state_get_compose'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
ipu6-drivers-unstable>   206 |                         return v4l2_subdev_get_try_compose(sd, state, pad);
ipu6-drivers-unstable>       |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable>       |                                v4l2_subdev_state_get_compose
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:206:32: warning: returning 'int' from a function with return type 'struct v4l2_rect *' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   206 |                         return v4l2_subdev_get_try_compose(sd, state, pad);
ipu6-drivers-unstable>       |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c: In function 'ipu_isys_subdev_open':
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:760:25: warning: initialization of 'struct v4l2_mbus_framefmt *' from 'int' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   760 |                         v4l2_subdev_get_try_format(sd, fh->state, i);
ipu6-drivers-unstable>       |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:762:25: warning: initialization of 'struct v4l2_rect *' from 'int' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   762 |                         v4l2_subdev_get_try_crop(sd, fh->state, i);
ipu6-drivers-unstable>       |                         ^~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.c:764:25: warning: initialization of 'struct v4l2_rect *' from 'int' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
ipu6-drivers-unstable>   764 |                         v4l2_subdev_get_try_compose(sd, fh->state, i);
ipu6-drivers-unstable>       |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
ipu6-drivers-unstable> cc1: some warnings being treated as errors
ipu6-drivers-unstable> make[5]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-psys.o] Error 1
ipu6-drivers-unstable> cc1: some warnings being treated as errors
ipu6-drivers-unstable> make[5]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.o] Error 1
ipu6-drivers-unstable> cc1: some warnings being treated as errors
ipu6-drivers-unstable> make[5]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-video.o] Error 1
ipu6-drivers-unstable> make[4]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:481: /build/source/drivers/media/pci/intel/ipu6] Error 2
ipu6-drivers-unstable> make[3]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:481: /build/source/drivers/media/pci/intel] Error 2
ipu6-drivers-unstable> make[2]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/Makefile:1921: /build/source] Error 2
ipu6-drivers-unstable> make[1]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/Makefile:240: __sub-make] Error 2
ipu6-drivers-unstable> make[1]: Leaving directory '/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/build'
ipu6-drivers-unstable> make: *** [Makefile:78: all] Error 2
error: build of '/nix/store/187wqmflljpbqi263mr866cprkln8s25-ipu6-drivers-unstable-2023-11-24.drv' on 'ssh-ng://nix-ssh@garnix4' failed: builder for '/nix/store/187wqmflljpbqi263mr866cprkln8s25-ipu6-drivers-unstable-2023-11-24.drv' failed with exit code 2;
       last 10 log lines:
       > cc1: some warnings being treated as errors
       > make[5]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-subdev.o] Error 1
       > cc1: some warnings being treated as errors
       > make[5]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-isys-video.o] Error 1
       > make[4]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:481: /build/source/drivers/media/pci/intel/ipu6] Error 2
       > make[3]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/scripts/Makefile.build:481: /build/source/drivers/media/pci/intel] Error 2
       > make[2]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/Makefile:1921: /build/source] Error 2
       > make[1]: *** [/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/source/Makefile:240: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/digcs5lpdv2p7wg62ivmixya50zh9pc9-linux-6.8.7-dev/lib/modules/6.8.7/build'
       > make: *** [Makefile:78: all] Error 2
       For full logs, run 'nix log /nix/store/187wqmflljpbqi263mr866cprkln8s25-ipu6-drivers-unstable-2023-11-24.drv'.
error: builder for '/nix/store/187wqmflljpbqi263mr866cprkln8s25-ipu6-drivers-unstable-2023-11-24.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/hx94dy8c5ibshc2a4csxrw6c2ir4634v-linux-6.8.7-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hb4fn1q8xac6836if536x45vdin5nd9v-nixos-system-thinkpad-x1-24.05pre-git.drv' failed to build
```
EDIT: it doesn't build with Kernel 6.8.8 either when enabling `hardware.ipu6`.

# Reporting partial success with Kernel 6.6.29

I got it building with this kernel version while enabling `hardware.ipu6`, and now Firefox detects the camera!

Screenshot
![2024-05-03T15:23:38,936504625+02:00](https://github.com/NixOS/nixpkgs/assets/443978/62c94753-19d3-4d61-a225-eac1e69c3349)

However, it doesn't work. I noticed some initialization issues with ipu6, here's what I found in the logs:
```console
[    4.029442] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    4.029915] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[    4.029942] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[    4.029945] intel-ipu6 0000:00:05.0: mapped as: 0x0000000056b1da4f
[    4.030004] intel-ipu6 0000:00:05.0: IPU in secure mode
[    4.030006] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    4.030007] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    4.032872] intel-ipu6 0000:00:05.0: IPC reset done
[    4.032875] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    4.053945] intel-ipu6 0000:00:05.0: FW version: 20230102
[    4.056904] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[    4.056922] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[    4.056924] intel-ipu6 0000:00:05.0: mapped as: 0x0000000052e81dfa
[    4.056978] intel-ipu6 0000:00:05.0: IPU in secure mode
[    4.056982] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    4.056984] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    4.059320] intel-ipu6 0000:00:05.0: IPC reset done
[    4.059324] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    4.086899] intel-ipu6 0000:00:05.0: FW version: 20230102
[    4.105448] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[    4.105465] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[    4.105466] intel-ipu6 0000:00:05.0: mapped as: 0x0000000056b1da4f
[    4.105530] intel-ipu6 0000:00:05.0: IPU in secure mode
[    4.105531] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    4.105531] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    4.107369] intel-ipu6 0000:00:05.0: IPC reset done
[    4.107372] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    4.121801] intel-ipu6 0000:00:05.0: FW version: 20230102
[    4.153679] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[    4.153697] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[    4.153699] intel-ipu6 0000:00:05.0: mapped as: 0x0000000056b1da4f
[    4.153779] intel-ipu6 0000:00:05.0: IPU in secure mode
[    4.153781] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    4.153783] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    4.155868] intel-ipu6 0000:00:05.0: IPC reset done
[    4.155871] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    4.175397] intel-ipu6 0000:00:05.0: FW version: 20230102
[    4.205734] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[    4.205758] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[    4.205759] intel-ipu6 0000:00:05.0: mapped as: 0x0000000056b1da4f
[    4.205805] intel-ipu6 0000:00:05.0: IPU in secure mode
[    4.205806] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    4.205807] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    4.208848] intel-ipu6 0000:00:05.0: IPC reset done
[    4.208850] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    4.226623] intel-ipu6 0000:00:05.0: FW version: 20230102
[    4.229989] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[    4.230006] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[    4.230008] intel-ipu6 0000:00:05.0: mapped as: 0x0000000052e81dfa
[    4.230086] intel-ipu6 0000:00:05.0: IPU in secure mode
[    4.230087] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    4.230088] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    4.232413] intel-ipu6 0000:00:05.0: IPC reset done
[    4.232415] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    4.253588] intel-ipu6 0000:00:05.0: FW version: 20230102
[    4.275052] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[    4.275101] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[    4.275101] intel-ipu6 0000:00:05.0: mapped as: 0x0000000056b1da4f
[    4.275139] intel-ipu6 0000:00:05.0: IPU in secure mode
[    4.275142] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    4.275144] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    4.276982] intel-ipu6 0000:00:05.0: IPC reset done
[    4.276984] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    4.290889] intel-ipu6 0000:00:05.0: FW version: 20230102
[    4.295167] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[    4.295195] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[    4.295197] intel-ipu6 0000:00:05.0: mapped as: 0x0000000052e81dfa
[    4.295242] intel-ipu6 0000:00:05.0: IPU in secure mode
[    4.295244] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    4.295245] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    4.296961] intel-ipu6 0000:00:05.0: IPC reset done
[    4.296964] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    4.313000] intel-ipu6 0000:00:05.0: FW version: 20230102
[    4.324423] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[    4.324456] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[    4.324459] intel-ipu6 0000:00:05.0: mapped as: 0x0000000056b1da4f
[    4.324523] intel-ipu6 0000:00:05.0: IPU in secure mode
[    4.324528] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    4.324531] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    4.326631] intel-ipu6 0000:00:05.0: IPC reset done
[    4.326633] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    4.351242] intel-ipu6 0000:00:05.0: FW version: 20230102
[    4.353261] intel-ipu6 0000:00:05.0: Found supported sensor INT3474:01
[    4.353389] intel-ipu6 0000:00:05.0: Connected 1 cameras
[    4.354212] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[    4.362581] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[    4.432072] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[    4.432106] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[    4.434506] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[    4.434609] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
[    4.573991] intel-ipu6-isys intel-ipu6-isys0: bind ov2740 2-0036 nlanes is 2 port is 1
[    4.574060] intel-ipu6-isys intel-ipu6-isys0: All sensor registration completed.
[    5.566712] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[    5.566722] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[    6.649142] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[    6.650279] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[    7.702014] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[    7.702135] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[    8.726042] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[    8.726169] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[    9.748076] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[    9.748201] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   10.771004] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   10.771166] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   11.793544] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   11.793650] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   12.817094] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   12.817217] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   13.840887] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   13.841004] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
```
The good news is that it works on Slack! I had a successful test call where the camera worked without issues. Also a good test for my bluetooth headphones, though the audio quality isn't as great as on my other machine, need to work on this.
