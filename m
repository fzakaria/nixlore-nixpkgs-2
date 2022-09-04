From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblqr-1: darwin add missing carbon framework
Date: Sun, 04 Sep 2022 11:16:06 +0000
Message-ID: <135630.c1236314594@nixpkgs.nixlore.dev>
In-Reply-To: <135630@nixpkgs.nixlore.dev>
References: <135630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135630#issuecomment-1236314594
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a very similar issue with `liblqr1` on darwin on release-22.05, but with `AppKit` instead: https://github.com/ereslibre/dotfiles/runs/8174269167.

This is just a bump of nixpkgs/release-22.05. Last successful run was https://github.com/ereslibre/dotfiles/runs/8150047484 (with nixpkgs f4160d8a7b960c3e59169607b336d255dcb84410). First failing commit I could identify just with GH runs: 0b1090e62edc5ee44a3386c162fa407e45735182. Bisect pending.

I can reproduce the issue by trying to activate my home-manager, but I can build `liblqr1` in isolation on nixpkgs/release-22.5 on the very same machine; so cannot reproduce just by trying to build liblqr1 with `nix-build -A liblqr1`:

```
☸ home in dotfiles on  update-flake-lock [$]
❯ jq -r .nodes.nixpkgs.locked.rev flake.lock
013e8d86d9a3f33074c903c8ffcab0d34087b1ed

☸ home in dotfiles on  update-flake-lock [$]
❯ make
nix run '.#homeConfigurations."ereslibre@Rafaels-Air".hm-config.activationPackage'
warning: ignoring untrusted substituter 'https://workstations.cachix.org'
warning: ignoring untrusted substituter 'https://workstations.cachix.org'
error: builder for '/nix/store/yhfv2ng67l39z4ycs3ik733ammssm90l-liblqr-1-0.4.2.drv' failed with exit code 2;
       last 10 log lines:
       > libtool: compile:  clang -DHAVE_CONFIG_H -I. -I. -I.. -DDATADIR=\"/nix/store/illjxmhcaslif3j0nxw0mrl6217gmasg-liblqr-1-0.4.2/share/liblqr-1\" -I.. -I/nix/store/076lwg66shi066i6rksnm0y9acq1nsmn-glib-2.72.3-dev/include/glib-2.0 -I/nix/store/2vlnj2x13s88x73i16czxbx43skhi613-glib-2.72.3/lib/glib-2.0/include -I/nix/store/illjxmhcaslif3j0nxw0mrl6217gmasg-liblqr-1-0.4.2/include -fvisibility=hidden -g -O2 -Wall -c lqr_progress.c  -fno-common -DPIC -o .libs/lqr_progress.o
       > /nix/store/zhb1b88lw5qxhk50f75dgfwwh5m0cg7i-bash-5.1-p16/bin/bash ../libtool --tag=CC --mode=link clang  -g -O2 -Wall   -o liblqr-1.la -rpath /nix/store/illjxmhcaslif3j0nxw0mrl6217gmasg-liblqr-1-0.4.2/lib -version-info 3:2:3  lqr_gradient.lo lqr_rwindow.lo lqr_energy.lo lqr_cursor.lo lqr_carver.lo lqr_carver_list.lo lqr_carver_bias.lo lqr_carver_rigmask.lo lqr_vmap.lo lqr_vmap_list.lo lqr_progress.lo -L/nix/store/2vlnj2x13s88x73i16czxbx43skhi613-glib-2.72.3/lib -lglib-2.0 -lm
       > libtool: link: clang -dynamiclib -Wl,-flat_namespace -Wl,-undefined -Wl,suppress -o .libs/liblqr-1.0.dylib  .libs/lqr_gradient.o .libs/lqr_rwindow.o .libs/lqr_energy.o .libs/lqr_cursor.o .libs/lqr_carver.o .libs/lqr_carver_list.o .libs/lqr_carver_bias.o .libs/lqr_carver_rigmask.o .libs/lqr_vmap.o .libs/lqr_vmap_list.o .libs/lqr_progress.o   -L/nix/store/2vlnj2x13s88x73i16czxbx43skhi613-glib-2.72.3/lib -lglib-2.0 -lm  -O2   -install_name  /nix/store/illjxmhcaslif3j0nxw0mrl6217gmasg-liblqr-1-0.4.2/lib/liblqr-1.0.dylib -compatibility_version 4 -current_version 4.2 -Wl,-single_module
       > ld: file not found: /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit for architecture x86_64
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[2]: *** [Makefile:357: liblqr-1.la] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-liblqr-1-0.4.2.drv-0/source/lqr'
       > make[1]: *** [Makefile:332: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-liblqr-1-0.4.2.drv-0/source'
       > make: *** [Makefile:242: all] Error 2
       For full logs, run 'nix log /nix/store/yhfv2ng67l39z4ycs3ik733ammssm90l-liblqr-1-0.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/f1yyrib85mz76hl6ri3r7cxb55nqvnb9-imagemagick-7.1.0-47.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zmv832a3h5crx72qfr52cm7d92n76vrv-zbar-0.23.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pch8kvr2sp0bl2mz6c2fzvg5hq135p7j-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7pwgay4fnhlj93rcpf1m3frxch4b6wfw-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/48kxwhyxjbgpcxaz6xp24973z9lnzssk-home-manager-generation.drv' failed to build
make: *** [Makefile:3: switch] Error 1
```

vs (on the same machine, same nixpkgs revision as the dotfiles nix flake lock)

```
☸ home in nixpkgs on  HEAD (013e8d8)
❯ nix-build -A liblqr1
warning: ignoring untrusted substituter 'https://workstations.cachix.org'
/nix/store/7di83x2mqj8dqxzvp873cbw737jivrba-liblqr-1-0.4.2
```

I would like to help fix this issue, but I don't know what could be the problem at this time. Did you folks understand what happened last year regarding this specific issue?

/cc @SuperSandro2000 @happysalada
