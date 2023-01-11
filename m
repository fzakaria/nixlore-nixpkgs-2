From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Qt5 spring cleaning
Date: Wed, 11 Jan 2023 20:56:55 +0000
Message-ID: <210062.c1379474753@nixpkgs.nixlore.dev>
In-Reply-To: <210062@nixpkgs.nixlore.dev>
References: <210062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210062#issuecomment-1379474753
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 

nix-build -A qt5.qtbase --keep-failed --option sandbox false leads to another error:

```console
Info: creating stash file /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/.qmake.stash

This is the Qt Open Source Edition.

You have already accepted the terms of the Open Source license.

Running configuration tests...
Checking for valid makespec... 
+ cd /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/config.tests/verifyspec && /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/bin/qmake "CONFIG -= qt debug_and_release app_bundle lib_bundle" "CONFIG += shared warn_off console single_arch" 'QMAKE_LIBDIR += /nix/store/p1f8q6ah1g7hdqmj884jcy5g0mblmwnr-icu4c-72.1/lib /nix/store/yhfhj629lw5gga57rhwk3dxmg0z9qqb7-zlib-1.2.13/lib /nix/store/00q4lynafzzjfamfz50wkn2akw6vy3m5-libjpeg-turbo-2.1.4/lib /nix/store/dpdg4rb2lzrvwjyq5pk0266pv3d626s8-harfbuzz-5.3.1/lib /nix/store/c6awr8178hwbbclx4qx0frj14waw4x2b-openssl-3.0.7/lib' 'INCLUDEPATH += /nix/store/gv0wb22dc5c08y5hs0vlymflz3bn29iy-icu4c-72.1-dev/include /nix/store/znbipr33nxyy4qq3xzbfgs68v0p7x6iw-zlib-1.2.13-dev/include /nix/store/8hisgy94pmpikfx29idb223am7b1r9bd-libjpeg-turbo-2.1.4-dev/include /nix/store/dr0lfk9b571bicwgrhahd545n00jcgmk-harfbuzz-5.3.1-dev/include /nix/store/v68z49acirkr8m1k2nrwghyiz324p9dh-openssl-3.0.7-dev/include' /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/config.tests/verifyspec
> Info: creating stash file /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/config.tests/.qmake.stash
+ cd /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/config.tests/verifyspec && MAKEFLAGS= /nix/store/7lcwpgskn4r1fjgkfiwkyc315xc89ssl-gnumake-4.4/bin/make
> The macosx platform SDK has been changed from version  to version 13.1.
> This requires a fresh build of your project. Please wipe the build directory
> including the qmake cache in /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/config.tests/.qmake.stash
> /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/mkspecs/features/mac/sdk.mk:24: *** ^.  Stop.
Note: -docdir is not a subdirectory of -prefix.
Note: -plugindir is not a subdirectory of -prefix.
Note: -qmldir is not a subdirectory of -prefix.

ERROR: Cannot compile a minimal program. The toolchain or QMakeSpec is broken.
note: keeping build directory '/private/tmp/nix-build-qtbase-5.15.8.drv-5'
error: builder for '/nix/store/jvivqgcz3pih3xp2mizaffs1cc8fv8jg-qtbase-5.15.8.drv' failed with exit code 3;
       last 10 log lines:
       > + cd /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/config.tests/verifyspec && MAKEFLAGS= /nix/store/7lcwpgskn4r1fjgkfiwkyc315xc89ssl-gnumake-4.4/bin/make
       > > The macosx platform SDK has been changed from version  to version 13.1.
       > > This requires a fresh build of your project. Please wipe the build directory
       > > including the qmake cache in /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/config.tests/.qmake.stash
       > > /private/tmp/nix-build-qtbase-5.15.8.drv-5/qtbase-9cf586d/mkspecs/features/mac/sdk.mk:24: *** ^.  Stop.
       > Note: -docdir is not a subdirectory of -prefix.
       > Note: -plugindir is not a subdirectory of -prefix.
       > Note: -qmldir is not a subdirectory of -prefix.
       >
       > ERROR: Cannot compile a minimal program. The toolchain or QMakeSpec is broken.
       For full logs, run 'nix log /nix/store/jvivqgcz3pih3xp2mizaffs1cc8fv8jg-qtbase-5.15.8.drv'.
```
