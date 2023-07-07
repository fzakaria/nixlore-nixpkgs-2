From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules-7.0.6-6.3.3
Date: Fri, 07 Jul 2023 09:20:39 +0000
Message-ID: <232959.c1625118059@nixpkgs.nixlore.dev>
In-Reply-To: <232959@nixpkgs.nixlore.dev>
References: <232959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232959#issuecomment-1625118059
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstable channle, try to install virtualbox,  same Metadata, Build log:
[I] randy@nixos ~ [1]> sudo nixos-rebuild switch
error: builder for '/nix/store/s715w3ac3jwrl9rd2b6p4qz9qn9iw5wh-VirtualBox-GuestAdditions-7.0.6-6.3.3.drv' failed with exit code 2;
       last 10 log lines:
       > /build/install/src/vboxguest-7.0.6/vboxguest/r0drv/linux/memobj-r0drv-linux.c: In function 'rtR0MemObjNativeMapUser':
       > /build/install/src/vboxguest-7.0.6/vboxguest/r0drv/linux/memobj-r0drv-linux.c:1876:35: error: assignment of read-only member 'vm_flags'
       >  1876 |                     vma->vm_flags |= VM_DONTEXPAND | VM_DONTDUMP;
       >       |                                   ^~
       > make[3]: *** [/nix/store/bi8mfrqha64hilpk4mrhmgwi2w255gx8-linux-6.3.3-dev/lib/modules/6.3.3/source/scripts/Makefile.build:252: /build/install/src/vboxguest-7.0.6/vboxguest/combined-os-specific.o] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > make[2]: *** [/nix/store/bi8mfrqha64hilpk4mrhmgwi2w255gx8-linux-6.3.3-dev/lib/modules/6.3.3/source/Makefile:2025: /build/install/src/vboxguest-7.0.6/vboxguest] Error 2
       > make[1]: *** [/build/install/src/vboxguest-7.0.6/vboxguest/Makefile-footer.gmk:133: vboxguest] Error 2
       > make[1]: Leaving directory '/build/install/src/vboxguest-7.0.6/vboxguest'
       > make: *** [Makefile:49: vboxguest] Error 2
       For full logs, run 'nix log /nix/store/s715w3ac3jwrl9rd2b6p4qz9qn9iw5wh-VirtualBox-GuestAdditions-7.0.6-6.3.3.drv'.
error: 1 dependencies of derivation '/nix/store/aczi4dkzixz5h5nqg6g073i4iqcsc9mp-VirtualBox-GuestAdditions-7.0.6-6.3.3_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w655ky6hq0qdgymq97dl9f7k5l7749gw-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/89jhcyi0dnr6lllgdx3m6v52pxvlh883-linux-6.3.3-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cvx6m7xa59w75dxc4mm22m7yaas2wkw1-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v4hh3p40b994099mrkgysq80pf7k1nm3-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8z97pifijz20czflgx3qgacvp588d5xg-unit-virtualbox.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gi78c0mlrn1hkz04sq4k3q9yvkk7rcaw-xsession-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/na3k6ksci27xwahjvdzrzp1scy3ckrlr-nixos-system-nixos-23.11.20230524.f91ee30.drv' failed to build
