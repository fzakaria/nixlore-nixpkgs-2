From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjack2 doesn't cross-compile
Date: Fri, 04 Dec 2020 20:44:36 +0000
Message-ID: <96548.c739009827@nixpkgs.nixlore.dev>
In-Reply-To: <96548@nixpkgs.nixlore.dev>
References: <96548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96548#issuecomment-739009827
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When disabling `dbus` support, it works:

```nix
((pkgs.pkgsCross.raspberryPi.libjack2
  .override { dbus = null; })
  .overrideAttrs(old: { dontAddWafCrossFlags = "true"; }))
```

However, when dbus is activated, it doesn't – same error message as above. It seems like `dbus` does not show up in the pkgs-config path for whatever reason. Also the log says that it can't find pkg-config, which simply is not true. Last line from `/build/source/build/config.log`: 

```
Checking for program 'pkg-config'
not found
find program=['pkg-config'] paths=['/nix/store/57vnlndwnjsxrsyf787d486xhvjkfd3d-armv6l-unknown-linux-gnueabihf-pkg-config-wrapper-0.29.2/bin', '/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/bin', '/nix/store/5r503z502ign3045p957svdajs574fny-python-2.7.18/bin', '/nix/store/5gzrrvski9kpjsf4f7gl9xcgk99cgifv-patchelf-0.12/bin', '/nix/store/7iry8lxzr51rz7hym1cna9ldmqs7nn62-armv6l-unknown-linux-gnueabihf-stage-final-gcc-debug-wrapper-9.3.0/bin', '/nix/store/hyflmj1vmip085py56c8an4jdj1jbj0i-armv6l-unknown-linux-gnueabihf-stage-final-gcc-debug-9.3.0/bin', '/nix/store/rd262yl2bi69dcfjjg10hgkc9sm9s8p9-glibc-2.31-armv6l-unknown-linux-gnueabihf-bin/bin', '/nix/store/w9wc0d31p4z93cbgxijws03j5s2c4gyf-coreutils-8.31/bin', '/nix/store/g42rzry01phgpsn9bb31mmw3qn5vjk58-armv6l-unknown-linux-gnueabihf-binutils-wrapper-2.31.1/bin', '/nix/store/pi4ixqyvg3495ay0cq9b5awpq80z4jvh-armv6l-unknown-linux-gnueabihf-binutils-2.31.1/bin', '/nix/store/rd262yl2bi69dcfjjg10hgkc9sm9s8p9-glibc-2.31-armv6l-unknown-linux-gnueabihf-bin/bin', '/nix/store/w9wc0d31p4z93cbgxijws03j5s2c4gyf-coreutils-8.31/bin', '/nix/store/w9wc0d31p4z93cbgxijws03j5s2c4gyf-coreutils-8.31/bin', '/nix/store/aja0dimyn0sg5b9zf1cav4k43p8h5xqc-findutils-4.7.0/bin', '/nix/store/5w7hcdvdqh8nw7yfiip0ywxnncqwn4wj-diffutils-3.7/bin', '/nix/store/mgkwf0c30x2xdw98nh7kj40n83wwv9sf-gnused-4.8/bin', '/nix/store/xhvk95cjr2dk339airqxqfk04c0zras6-gnugrep-3.4/bin', '/nix/store/4z79ipgxqn80ns7mpax25zmb77i3ndfw-gawk-5.1.0/bin', '/nix/store/1yyn6aar4kw3vjn2fs5xv5jxywdly8wn-gnutar-1.32/bin', '/nix/store/ljjm1r3hn8wmlh5gp38vms13hipjmygy-gzip-1.10/bin', '/nix/store/fk8lj79i2jsd8psj3sk9qn9zfhmhf74s-bzip2-1.0.6.0.1-bin/bin', '/nix/store/n6pcva97lbir5fi50hqa6wpq5m493482-gnumake-4.3/bin', '/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin', '/nix/store/w7javjan9x0w0pp91nl3finlfd28b2b0-patch-2.7.6/bin', '/nix/store/9x8vjfxjz2wv7xb90vwv5i697z6gr7d2-xz-5.2.5-bin/bin'] var='PKGCONFIG' -> None
from /build/source/dbus: Could not find the program ['pkg-config']
from /build/source: jackdbus was explicitly requested but cannot be built
```
