From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Tue, 25 May 2021 13:21:29 +0000
Message-ID: <124372.c847865159@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-847865159
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have similar issue:
```sh
ymatsiuk in nixps in nixos on  xps13/9310/sway [⇡] took 7s ❯ nix flake update
warning: updating lock file '/etc/nixos/flake.lock':
* Updated 'nixpkgs': 'github:nixos/nixpkgs/900115a4f7fdd9189e7803ca781a65be663f2c89' -> 'github:nixos/nixpkgs/ea7d4aa9b8225abd6147339f0d56675d6f1f0fd1'
warning: Git tree '/etc/nixos' is dirty
ymatsiuk in nixps in nixos on  xps13/9310/sway [!⇡] took 9s ❯ sudo nixos-rebuild switch --flake .
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: builder for '/nix/store/qnfz0dpcmgjvl1hmzz5jrf37yr269skv-font-bh-100dpi-1.0.3.drv' failed with exit code 126;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/530vs01d6ig2yvzay2fn1c9jklpj9bfc-font-bh-100dpi-1.0.3.tar.bz2
       > source root is font-bh-100dpi-1.0.3
       > setting SOURCE_DATE_EPOCH to timestamp 1289851218 of file font-bh-100dpi-1.0.3/INSTALL
       > patching sources
       > configuring
       > configure flags: --disable-dependency-tracking --prefix=/nix/store/wnq6nzlg2zixlfiz7yw3vncdrvp530g4-font-bh-100dpi-1.0.3 --with-fontrootdir=\$\(out\)/lib/X11/fonts
       > /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
       For full logs, run 'nix log /nix/store/qnfz0dpcmgjvl1hmzz5jrf37yr269skv-font-bh-100dpi-1.0.3.drv'.
error: builder for '/nix/store/zaksdvslqssn7qlbif5qgvpq0h1f111x-font-bh-lucidatypewriter-100dpi-1.0.3.drv' failed with exit code 126;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/w1hzp0nsyskhgzbipx3l8r3ncxg6dkpb-font-bh-lucidatypewriter-100dpi-1.0.3.tar.bz2
       > source root is font-bh-lucidatypewriter-100dpi-1.0.3
       > setting SOURCE_DATE_EPOCH to timestamp 1289851816 of file font-bh-lucidatypewriter-100dpi-1.0.3/INSTALL
       > patching sources
       > configuring
       > configure flags: --disable-dependency-tracking --prefix=/nix/store/j12wlka8vvl4f60ilvzly23scq6qpxa7-font-bh-lucidatypewriter-100dpi-1.0.3 --with-fontrootdir=\$\(out\)/lib/X11/fonts
       > /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
       For full logs, run 'nix log /nix/store/zaksdvslqssn7qlbif5qgvpq0h1f111x-font-bh-lucidatypewriter-100dpi-1.0.3.drv'.
error: builder for '/nix/store/wj3pkqjfal6sspim5j517jqidxzmrzbc-font-bh-lucidatypewriter-75dpi-1.0.3.drv' failed with exit code 126;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/l5fd412r7zbp1d2z9hvhmnbxqqgl9vc5-font-bh-lucidatypewriter-75dpi-1.0.3.tar.bz2
       > source root is font-bh-lucidatypewriter-75dpi-1.0.3
       > setting SOURCE_DATE_EPOCH to timestamp 1289852089 of file font-bh-lucidatypewriter-75dpi-1.0.3/INSTALL
       > patching sources
       > configuring
       > configure flags: --disable-dependency-tracking --prefix=/nix/store/gx05ah22spi3wmnfdv0h9qhlv37p9nhw-font-bh-lucidatypewriter-75dpi-1.0.3 --with-fontrootdir=\$\(out\)/lib/X11/fonts
       > /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
       For full logs, run 'nix log /nix/store/wj3pkqjfal6sspim5j517jqidxzmrzbc-font-bh-lucidatypewriter-75dpi-1.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/r16psjb5714k8q7hd7i9d367lj5p6gg0-X11-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4wrba2hm0azr2rinm4mjcbwnvmla07z1-fc-00-nixos-cache.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rjanhdqqdp3r6zr0wnnjrbn09cy7zvjr-fontconfig-conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q4gd0h0v1j2zgaw52hd889prqjqy4193-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p0gnbm7vzx705kgvnh2nj277y1rb7f9p-nixos-system-nixps-21.11.20210524.ea7d4aa.drv' failed to build
error: getting status of '/tmp/nixos-rebuild.qKxFGB/result': No such file or directory
```
