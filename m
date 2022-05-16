From: "reversebeginner" <reversebeginner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Install redpanda
Date: Mon, 16 May 2022 02:10:14 +0000
Message-ID: <172784.c1127141528@nixpkgs.nixlore.dev>
In-Reply-To: <172784@nixpkgs.nixlore.dev>
References: <172784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172784#issuecomment-1127141528
X-GitHub-Login: reversebeginner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, `nixos-unstable` is now got the fix, but installing with `nix-env -iA nixos-unstable.redpanda` still have the same issue with the exact `hash mismatch` error message.

```bash
trying https://github.com/redpanda-data/redpanda/releases/download/v21.11.15/rpk-linux-amd64.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
copying path '/nix/store/k0np19xv7wjc1grhrb2y6r85qiv1cikd-gcc-wrapper-11.2.0' from 'https://cache.nixos.org'...
100 12.2M  100 12.2M    0     0   246k      0  0:00:50  0:00:50 --:--:--  344k
unpacking source archive /build/rpk-linux-amd64.zip
hash mismatch in fixed-output derivation '/nix/store/y6s05qcli1q7czc84qjax3825as1k1cj-source':
  wanted: sha256:0ipmi3viw8ar7qgqbdh8s2ci4d9fwcg4y1acdzkfjzswapp0xzk1
  got:    sha256:0vpxn7kcpqylk0nc74m6yxgwwf8ns8pyb6kxnmnmv2x58f8x4c8n
cannot build derivation '/nix/store/gxl7pmalwkkd6rrb9gqwspyxjs5fiqfb-redpanda-21.11.15.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gxl7pmalwkkd6rrb9gqwspyxjs5fiqfb-redpanda-21.11.15.drv' failed
```

I also try to using `nix-shell -pA nixos-unstable.redpanda` and got this error.

```bash
error: attribute 'nixos-unstable' in selection path 'nixos-unstable.redpanda' not found
```

Perhaps it's still not cached into [https://cache.nixos.org](https://cache.nixos.org)?
So I try to create `shell.nix` commit hash from [https://status.nixos.org](https://status.nixos.org) and run `nix-shell`.

```nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/43ff6cb1c027d13dc938b88eb099462210fea52f.tar.gz") {} }:
pkgs.mkShell {
    buildInputs = with pkgs; [
        redpanda
    ];
}
```

The build is working but I think something is not right at the bottom of the log, No configure script and no Makefile.

```bash
unpacking 'https://github.com/NixOS/nixpkgs/archive/43ff6cb1c027d13dc938b88eb099462210fea52f.tar.gz'...
these derivations will be built:
  /nix/store/wiczd3c7inv7yfkl45j3fijd8k12hjx7-redpanda-21.11.15.drv
these paths will be fetched (60.76 MiB download, 265.47 MiB unpacked):
  /nix/store/01dww3kbj952cbbacnwbpzc4y3qr7clc-glibc-2.34-115-bin
  /nix/store/05mkc07kfb90mn447hahql6c6g2x1hqx-findutils-4.9.0
  /nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16
  /nix/store/14x16vm32xsma7x12xqr3pnsqdvgnys5-attr-2.5.1
  /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0
  /nix/store/66g02p5xrp0rq97gz4ay1fms3myq7m66-gawk-5.1.1
  /nix/store/6prhxg91vfvzv36rncrmkkja9965k8p3-xz-5.2.5
  /nix/store/712mqbdmnmhqvzg70sv9z2n1ch3znzix-ed-1.18
  /nix/store/7b2z05mgfwgb58ya4i3gynhvjw22v29q-xz-5.2.5-bin
  /nix/store/7ijl33rxl0hk6gzmy3kv3lgmyvn20nga-patch-2.7.6
  /nix/store/7pma8aiqljhhglrgymdyap53xwg3rwkm-acl-2.3.1
  /nix/store/96q22iw1i2m960x9y3v6fsj55691pzdl-patchelf-0.14.5
  /nix/store/99f5nyf2zm2fp6h5gscs6q1slz3wr56r-zlib-1.2.12
  /nix/store/a67im0cyllas55kcbbj7drngw45pipry-gnutar-1.34
  /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0
  /nix/store/bl9i554mbw48x0fw3lwdkni938j7wfii-binutils-wrapper-2.38
  /nix/store/crpnj8ssz0va2q0p5ibv9i6k6n52gcya-stdenv-linux
  /nix/store/fg0a35schqdja6315a4krrdi8cvc9ibc-gnugrep-3.7
  /nix/store/fgv23dlz5dq044ymv9xjwwnmh24vhhcm-pcre-8.45
  /nix/store/hskzn2a0d8bdajrw2ahkk50cd5r7n0yw-expand-response-params
  /nix/store/i633yj06994wbb89b88nm5kb4pbm8h4r-gcc-11.3.0
  /nix/store/ma28jbm5dibyw031zjmg1bw2bpn07978-diffutils-3.8
  /nix/store/mb3si9vz7b68jhp64ysriq1h3w2p19bd-bzip2-1.0.6.0.2-bin
  /nix/store/mwhrhpp6jm5asnyblkfs93ya914jy6hq-gzip-1.12
  /nix/store/pbh7amf03i8fj84x5gh5dw2ir6g20w04-bash-interactive-5.1-p8-dev
  /nix/store/pv1vnwdlqscmyvv1yqgpdw3hbh0flnrh-gcc-11.3.0-lib
  /nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38
  /nix/store/sj79hrik04nyhz7g5j7vkljgkd79w227-gnused-4.8
  /nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev
  /nix/store/va41lpns8ajia679z48zry4xwird8s89-bzip2-1.0.6.0.2
  /nix/store/x7sxk4xww4xczsjrmz0xwnimsp9ifdvg-gnumake-4.3
  /nix/store/ybkkrhdwdj227kr20vk8qnzqnmj7a06x-glibc-2.34-115
copying path '/nix/store/pbh7amf03i8fj84x5gh5dw2ir6g20w04-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ybkkrhdwdj227kr20vk8qnzqnmj7a06x-glibc-2.34-115' from 'https://cache.nixos.org'...
copying path '/nix/store/va41lpns8ajia679z48zry4xwird8s89-bzip2-1.0.6.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/712mqbdmnmhqvzg70sv9z2n1ch3znzix-ed-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16' from 'https://cache.nixos.org'...
copying path '/nix/store/hskzn2a0d8bdajrw2ahkk50cd5r7n0yw-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/14x16vm32xsma7x12xqr3pnsqdvgnys5-attr-2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/66g02p5xrp0rq97gz4ay1fms3myq7m66-gawk-5.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pv1vnwdlqscmyvv1yqgpdw3hbh0flnrh-gcc-11.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/01dww3kbj952cbbacnwbpzc4y3qr7clc-glibc-2.34-115-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/x7sxk4xww4xczsjrmz0xwnimsp9ifdvg-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/mb3si9vz7b68jhp64ysriq1h3w2p19bd-bzip2-1.0.6.0.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/sj79hrik04nyhz7g5j7vkljgkd79w227-gnused-4.8' from 'https://cache.nixos.org'...
copying path '/nix/store/mwhrhpp6jm5asnyblkfs93ya914jy6hq-gzip-1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7pma8aiqljhhglrgymdyap53xwg3rwkm-acl-2.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7ijl33rxl0hk6gzmy3kv3lgmyvn20nga-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/fgv23dlz5dq044ymv9xjwwnmh24vhhcm-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/6prhxg91vfvzv36rncrmkkja9965k8p3-xz-5.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/99f5nyf2zm2fp6h5gscs6q1slz3wr56r-zlib-1.2.12' from 'https://cache.nixos.org'...
copying path '/nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a67im0cyllas55kcbbj7drngw45pipry-gnutar-1.34' from 'https://cache.nixos.org'...
copying path '/nix/store/7b2z05mgfwgb58ya4i3gynhvjw22v29q-xz-5.2.5-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/fg0a35schqdja6315a4krrdi8cvc9ibc-gnugrep-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/96q22iw1i2m960x9y3v6fsj55691pzdl-patchelf-0.14.5' from 'https://cache.nixos.org'...
copying path '/nix/store/i633yj06994wbb89b88nm5kb4pbm8h4r-gcc-11.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ma28jbm5dibyw031zjmg1bw2bpn07978-diffutils-3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/05mkc07kfb90mn447hahql6c6g2x1hqx-findutils-4.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bl9i554mbw48x0fw3lwdkni938j7wfii-binutils-wrapper-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/crpnj8ssz0va2q0p5ibv9i6k6n52gcya-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/wiczd3c7inv7yfkl45j3fijd8k12hjx7-redpanda-21.11.15.drv'...
unpacking sources
unpacking source archive /nix/store/y6s05qcli1q7czc84qjax3825as1k1cj-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lz0bsma40x1ajp0frkq0iavwa59i9wzl-redpanda-21.11.15
shrinking /nix/store/lz0bsma40x1ajp0frkq0iavwa59i9wzl-redpanda-21.11.15/bin/rpk
patching script interpreter paths in /nix/store/lz0bsma40x1ajp0frkq0iavwa59i9wzl-redpanda-21.11.15
checking for references to /build/ in /nix/store/lz0bsma40x1ajp0frkq0iavwa59i9wzl-redpanda-21.11.15...
```

The `rpk` binary is exists.

```bash
[nix-shell:~]$ which rpk
/nix/store/lz0bsma40x1ajp0frkq0iavwa59i9wzl-redpanda-21.11.15/bin/rpk
```

But got this error while executing it.

```bash
[nix-shell:~]$ rpk --help
bash: /nix/store/lz0bsma40x1ajp0frkq0iavwa59i9wzl-redpanda-21.11.15/bin/rpk: No such file or directory
```

Sorry to bother you again @happysalada, really need to get this working but I'm new to Nix and really confused of what's going on. Perhaps I'll contribute in the future once I understand the system.
