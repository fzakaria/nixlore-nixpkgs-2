From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules-7.0.6-6.3.3
Date: Mon, 10 Jul 2023 14:30:27 +0000
Message-ID: <232959.c1629095157@nixpkgs.nixlore.dev>
In-Reply-To: <232959@nixpkgs.nixlore.dev>
References: <232959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232959#issuecomment-1629095157
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks to your advices, I really forget to update my flake lock file. I set linuxPackages_latest, then linux kernel from 6.3.3 to 6.4.2. :)   
but after I reboot I found my plasma is dead, without panel and responding, and the virtualbox still error: 

error: builder for '/nix/store/ikcfxb6x7qa7hn0jjjw4mlhwby9r9360-VirtualBox-GuestAdditions-7.0.8-6.4.2.drv' failed with exit code 2;
       last 10 log lines:
       > /build/install/src/vboxguest-7.0.8/vboxsf/regops.c:2402:48: error: 'struct iov_iter' has no member named 'iov'; did you mean '__iov'?
       >  2402 |         const struct iovec *pCurIov    = iter->iov;
       >       |                                                ^~~
       >       |                                                __iov
       > make[3]: *** [/nix/store/chrsc43yv3gxzx3f864d2f7fgbqvw6v1-linux-6.4.2-dev/lib/modules/6.4.2/source/scripts/Makefile.build:252: /build/install/src/vboxguest-7.0.8/vboxsf/regops.o] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > make[2]: *** [/nix/store/chrsc43yv3gxzx3f864d2f7fgbqvw6v1-linux-6.4.2-dev/lib/modules/6.4.2/source/Makefile:2026: /build/install/src/vboxguest-7.0.8/vboxsf] Error 2
       > make[1]: *** [/build/install/src/vboxguest-7.0.8/vboxsf/Makefile-footer.gmk:133: vboxsf] Error 2
       > make[1]: Leaving directory '/build/install/src/vboxguest-7.0.8/vboxsf'
       > make: *** [Makefile:58: vboxsf] Error 1
       For full logs, run 'nix log /nix/store/ikcfxb6x7qa7hn0jjjw4mlhwby9r9360-VirtualBox-GuestAdditions-7.0.8-6.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/2qvif7c4iz0kc7rscfb6hl1vsv7a6crk-VirtualBox-GuestAdditions-7.0.8-6.4.2_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dh8afxx484l3z8fhl2p1iqmdgmx39iza-kernel-modules.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-virtualbox-7.0.8.drv-0/VirtualBox-7.0.8/src/libs': Directory not empty
error: 1 dependencies of derivation '/nix/store/kc4a44xhawmkm9v7rag0gw3zaxw2vbd1-linux-6.4.2-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w10clsxrgfbfwgin3wil9a3i3ngaz7gf-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/257zmmmqhdsxwlrscs8645cql0s0m8hc-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6arws80dbdd6pcrn21078sz481zmvv1v-unit-virtualbox.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mfp414kdxd88qfy71g3lv2763398zcnb-xsession-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b8pcvl3b0b8ks6d1i0gg2ac4w1ln8bh2-nixos-system-nixos- 23.11.20230709.408c0e8.drv' failed to build

how is this error?
  const struct iovec *pCurIov    = iter->iov;
