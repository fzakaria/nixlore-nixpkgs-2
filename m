From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-tools fails to build on master
Date: Sun, 23 Oct 2022 21:35:10 +0000
Message-ID: <197430.c1288206420@nixpkgs.nixlore.dev>
In-Reply-To: <197430@nixpkgs.nixlore.dev>
References: <197430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197430#issuecomment-1288206420
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same on nixpkgs-unstable:

```
building '/nix/store/l0yvhjf961vcmw7s22wmnw1q69iq6lny-unit-reload-systemd-vconsole-setup.service.drv'...
building '/nix/store/6vp0h0a49ml8dd2a5ssc89vml5cwwrjq-xsession-wrapper.drv'...
building '/nix/store/3fva3pfmrwddi8bd2xq517vfycz25msb-xserver-wrapper.drv'...
building '/nix/store/nmlgma8gq5qy55q3k640si21q5biv3nk-initrd-linux-5.15.74.drv'...
building '/nix/store/n7vchaca4g26byqzygd0m2xy329bgmy1-sddm.conf.drv'...
copying path '/nix/store/w22gy1ymsczn51brpva5dc74zg2mzkxp-qtspeech-5.15.6' from 'https://cache.nixos.org'...
building '/nix/store/8630iq4gh4mhd36sjaw7cmbbbi9v8mlk-google-chrome-106.0.5249.119.drv'...
error: builder for '/nix/store/yr7jx349mshyjr9ca10w84v60z3wfxvc-android-tools-31.0.3p1.drv' failed with exit code 2;
       last 10 log lines:
       > [ 51%] Linking CXX executable mke2fs.android
       > [ 51%] Built target mke2fs.android
       > /build/android-tools-31.0.3p1/vendor/adb/pairing_connection/pairing_connection.cpp: In static member function 'static PairingAuthPtr PairingConnectionCtx::CreatePairingAuthPtr(PairingConnectionCtx::Role, const Data&)':
       > /build/android-tools-31.0.3p1/vendor/adb/pairing_connection/pairing_connection.cpp:448:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wreturn-type-Wreturn-type8;;]
       >   448 | }
       >       | ^
       > make[1]: *** [CMakeFiles/Makefile2:439: vendor/CMakeFiles/libadb.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 51%] Built target fipsmodule
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/yr7jx349mshyjr9ca10w84v60z3wfxvc-android-tools-31.0.3p1.drv'.
error: 1 dependencies of derivation '/nix/store/rzpdnjsgy631rymdc7a49agcac77sqhj-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sczs4vq5ypfgrkhwwq1x366n69298ndy-nixos-system-x13-22.11.20221022.95aeaf8.drv' failed to build
 !  impure  ~/C/d/nixos-x260   $                
```
