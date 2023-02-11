From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 11 Feb 2023 12:32:24 +0000
Message-ID: <215551.rc1103619578@nixpkgs.nixlore.dev>
In-Reply-To: <215551.rc1101949048@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.rc1101949048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1103619578
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Block based hash optimized for disk images";
> +    homepage = "https://gitlab.com/nirs/blkhash";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ noisersup ];
> +    platforms = platforms.linux;
> +  };

It looks strange that the blkhash includes the qemu-nbd executable,
instead of requiring installation of the qemu-utils package, but I'm
not sure what are Nix guidlines for dependencies.

```
$ tree /nix/store/lhiks6dp87by27p4q7l8m2plbyfxpqwv-blkhash-0.6.1/bin
/nix/store/lhiks6dp87by27p4q7l8m2plbyfxpqwv-blkhash-0.6.1/bin
├── blksum
└── qemu-nbd
```

Other packages requiring qemu-utils use wrapProgram:
- pkgs/tools/virtualization/alpine-make-vm-image/default.nix
- pkgs/tools/misc/cloud-utils/default.nix
- pkgs/desktops/gnome/apps/gnome-boxes/default.nix
- pkgs/tools/virtualization/multipass/default.nix

alpine-make-vm-image has similar dependency, it uses qemu-img to create images.
Checking how it works shows that it installs also qemu-utils:

```
$ nix-env -i alpine-make-vm-image
...
copying path '/nix/store/nn3hia1xambkv3mas60d641r0zmig0zk-qemu-utils-7.2.0' from 'https://cache.nixos.org'...
```

After the installation, we have:
```
$ ls /nix/store/*-qemu-utils-*/bin/qemu-img
/nix/store/nn3hia1xambkv3mas60d641r0zmig0zk-qemu-utils-7.2.0/bin/qemu-img

$ ls -lha /nix/store/*-alpine-make-vm-image-*/bin
total 24K
dr-xr-xr-x. 2 nsoffer nsoffer  71 Jan  1  1970 .
dr-xr-xr-x. 3 nsoffer nsoffer  17 Jan  1  1970 ..
-r-xr-xr-x. 1 nsoffer nsoffer 784 Jan  1  1970 alpine-make-vm-image
-r-xr-xr-x. 1 nsoffer nsoffer 19K Jan  1  1970 .alpine-make-vm-image-wrapped
```

So it does not include the exexutable. Checking the scripts it does:

```
#! /nix/store/qqa28hmysc23yy081d178jfd9a1yk8aw-bash-5.2-p15/bin/bash -e
export PATH='...:/nix/store/nn3hia1xambkv3mas60d641r0zmig0zk-qemu-utils-7.2.0/bin:...'                                                                                 
exec -a "$0" "/nix/store/lzs1vsgrm77brfn7xg8dqaji61yvbxjc-alpine-make-vm-image-0.9.0/bin/.alpine-make-vm-image-wrapped"  "$@" 
```

The .alpine-make-vm-image-wrapped scripts uses qemu-img.

This looks like the expected result that we would like to have in blkhash, no?

Note: after removing alipine-make-vm-image, qemu-utils is left installed - this looks
like a bug.
```
$ nix-env -e alpine-make-vm-image
uninstalling 'alpine-make-vm-image-0.9.0'
building '/nix/store/qwm7ihnknbvrdijym6l4d5bndsgh446v-user-environment.drv'...

$ nix-collect-garbage 
finding garbage collector roots...
deleting garbage...

$ ls /nix/store/*-qemu-utils-*/bin/qemu-img
/nix/store/nn3hia1xambkv3mas60d641r0zmig0zk-qemu-utils-7.2.0/bin/qemu-img
```

I found that `nix-collect-garbage -d` does remove qemu-utils, so maybe this is
intended behavior.
