From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools: add distutils patch to support cross-compilation
Date: Wed, 18 May 2022 02:11:03 +0000
Message-ID: <173435.c1129493805@nixpkgs.nixlore.dev>
In-Reply-To: <173435@nixpkgs.nixlore.dev>
References: <173435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173435#issuecomment-1129493805
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a strange issue (not obviously related to this PR) where packages that depend on `cffi` as a native build input (such as `brotlicffi`) are attempting to build a version of `cffi` that is built for build platform but depends on host platform `libffi`. This obviously fails to build, with the following error:
```
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.12/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeee>
/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ld: skipping incompatible /nix/store/b7p34l2l1w21b6kvpv31kr65v0pdfyzh-libffi-armv6l-unknown-linux-gnueabihf-3.4.2/lib/libffi.so when searching for -lffi
/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ld: skipping incompatible /nix/store/b7p34l2l1w21b6kvpv31kr65v0pdfyzh-libffi-armv6l-unknown-linux-gnueabihf-3.4.2/lib/libffi.so when searching for -lffi
/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ld: cannot find -lffi: No such file or directory
/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ld: skipping incompatible /nix/store/b7p34l2l1w21b6kvpv31kr65v0pdfyzh-libffi-armv6l-unknown-linux-gnueabihf-3.4.2/lib/libffi.so when searching for -lffi
/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ld: skipping incompatible /nix/store/b7p34l2l1w21b6kvpv31kr65v0pdfyzh-libffi-armv6l-unknown-linux-gnueabihf-3.4.2/lib/libffi.so when searching for -lffi
collect2: error: ld returned 1 exit status
error: command '/nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/gcc' failed with exit code 1
```
