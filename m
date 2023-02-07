From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaylink / evdi build broken
Date: Tue, 07 Feb 2023 02:50:06 +0000
Message-ID: <200124.c1420119842@nixpkgs.nixlore.dev>
In-Reply-To: <200124@nixpkgs.nixlore.dev>
References: <200124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200124#issuecomment-1420119842
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm encountering fails as well. I only needed:
```nix
boot.extraModulePackages = with config.boot.kernelPackages; [
    evdi
  ];
```

My error log is very long but here's the tail end:

```
/build/source/module/evdi_painter.c: In function 'evdi_painter_grabpix_ioctl':
/build/source/module/evdi_painter.c:1060:9: error: implicit declaration of function 'drm_framebuffer_get' [-Werror=implicit-function-declaration]
 1060 |         drm_framebuffer_get(&efb->base);
      |         ^~~~~~~~~~~~~~~~~~~
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/gs8ciyzpr817jpf8b2bp3s3dgkp3x088-linux-6.1.8-dev/lib/modules/6.1.8/source/scripts/Makefile.build:250: /build/source/module/evdi_painter.o] Error 1
/build/source/module/evdi_fb.c: In function 'evdi_fbdev_destroy':
/build/source/module/evdi_fb.c:472:17: error: implicit declaration of function 'drm_framebuffer_unregister_private' [-Werror=implicit-function-declaration]
  472 |                 drm_framebuffer_unregister_private(&efbdev->efb.base);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/module/evdi_fb.c: At top level:
/build/source/module/evdi_fb.c:331:43: error: storage size of 'evdifb_funcs' isn't known
  331 | static const struct drm_framebuffer_funcs evdifb_funcs = {
      |                                           ^~~~~~~~~~~~
/build/source/module/evdi_fb.c: In function 'evdi_framebuffer_init':
/build/source/module/evdi_fb.c:350:1: error: control reaches end of non-void function [-Werror=return-type]
  350 | }
      | ^
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/gs8ciyzpr817jpf8b2bp3s3dgkp3x088-linux-6.1.8-dev/lib/modules/6.1.8/source/scripts/Makefile.build:250: /build/source/module/evdi_fb.o] Error 1
make[2]: *** [/nix/store/gs8ciyzpr817jpf8b2bp3s3dgkp3x088-linux-6.1.8-dev/lib/modules/6.1.8/source/Makefile:1992: /build/source/module] Error 2
make[2]: Leaving directory '/nix/store/gs8ciyzpr817jpf8b2bp3s3dgkp3x088-linux-6.1.8-dev/lib/modules/6.1.8/build'
make[1]: *** [Makefile:81: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:8: all] Error 2
```
