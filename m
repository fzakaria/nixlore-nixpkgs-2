From: "simonkampe" <simonkampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Mon, 07 Nov 2022 19:41:44 +0000
Message-ID: <196556.rc1015829323@nixpkgs.nixlore.dev>
In-Reply-To: <196556.rc1002223594@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.rc1002223594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r1015829323
X-GitHub-Login: simonkampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/igh-ethercat-master/default.nix b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    sed -i 's#RMMOD=/sbin/rmmod#LSMOD=${kmod}/bin/rmmod#' script/ethercatctl.in
> +    sed -i 's#MODINFO=/sbin/modinfo#LSMOD=${kmod}/bin/modinfo#' script/ethercatctl.in
> +    sed -i 's#IP=/bin/ip#LSMOD=${iproute2}/bin/ip#' script/ethercatctl.in
> +  '';
> +
> +  configurePhase = ''
> +    bash ./bootstrap
> +    ./configure --prefix=$out --with-linux-dir="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/" --disable-8139too --disable-e100 --disable-e1000 --disable-e1000e --disable-r8169 --disable-igb --enable-ccat

I'd love to, but when I change it to this:

```
preConfigure = ''
  bash ./bootstrap
'';

configureFlags = [
  "--prefix=$out"
  "--with-linux-dir=\"${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/\""
  "--disable-8139too"
  "--disable-e100"
  "--disable-e1000"
  "--disable-e1000e"
  "--disable-r8169"
  "--disable-igb"
  "--enable-ccat"
];
```

The build fails with error:

```
error: builder for '/nix/store/439fgy4j2mv50sbn5lrkff23v2wllzal-igh-ethercat-master-1.5.2-20221102-5.15.74.drv' failed with exit code 1;
       last 10 log lines:
       > checking if g++ PIC flag -fPIC -DPIC works... yes
       > checking if g++ static flag -static works... no
       > checking if g++ supports -c -o file.o... yes
       > checking if g++ supports -c -o file.o... (cached) yes
       > checking whether the g++ linker (ld) supports shared libraries... yes
       > checking dynamic linker characteristics... (cached) GNU/Linux ld.so
       > checking how to hardcode library paths into programs... immediate
       > checking whether to build kernel modules... yes
       > checking for Linux kernel sources...
       > configure: error: No configured Linux kernel sources in "/nix/store/hyqdfrp8m3287pq3xzip4yjrcb4wb3r2-linux-5.15.74-dev/lib/modules/5.15.74/build/"
       For full logs, run 'nix log /nix/store/439fgy4j2mv50sbn5lrkff23v2wllzal-igh-ethercat-master-1.5.2-20221102-5.15.74.drv'.
error: 1 dependencies of derivation '/nix/store/p6nk99sacbz0wmp4lach7h56acp8p117-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wajf27m0ll65w26gf1ci544l59dbiacd-linux-5.15.74-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0bhwlicclzj4fqgvs21y1gmnkbxrkwib-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fiwl835zdigk7xkblgpqnyyiqip1jk79-nixos-system-opennetic-22.11.20221107.dirty.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dczgx88gh1k2pnm697b0lnf0i29cpyif-ext4-fs.img.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gpkh82vkzhjfjqvv5wl9jqn4gabf47wp-nixos-sd-image-22.11.20221107.dirty-aarch64-linux.img.drv' failed to build
```

When I build it with `nix-build -A linuxKernel.packages.linux_5_15.igh-ethercat-master .`
