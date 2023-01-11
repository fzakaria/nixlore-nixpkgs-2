From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Qt5 spring cleaning
Date: Wed, 11 Jan 2023 19:53:59 +0000
Message-ID: <210062.c1379405727@nixpkgs.nixlore.dev>
In-Reply-To: <210062@nixpkgs.nixlore.dev>
References: <210062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210062#issuecomment-1379405727
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked your three commits and the qt5: 5.15.7 -> 5.15.8 update commit onto master so that I don't have to rebuild 500 package to build qtbase.

However on my aarch64-darwin machine I always run into the following issue:
```console
WARNING: Failure to find: /private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src/gui/qt5gui_metatypes.json
make[2]: Entering directory '/private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src/gui'
/private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src/gui/qvkgen_wrapper.sh vulkan/vk.xml /private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/header.LGPL vulkan/qvulkanfunctions
make[2]: *** [Makefile:2749: vulkan/qvulkanfunctions.h] Segmentation fault: 11
make[2]: *** Deleting file 'vulkan/qvulkanfunctions.h'
make[2]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src/gui'
make[1]: *** [Makefile:533: sub-gui-make_first] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src'
make: *** [Makefile:54: sub-src-make_first] Error 2
note: keeping build directory '/private/tmp/nix-build-qtbase-5.15.8.drv-3'
error: builder for '/nix/store/s124k9ap6zsvyb98hbfh8d6d71g5mh5c-qtbase-5.15.8.drv' failed with exit code 2;
       last 10 log lines:
       > cd gui/ && ( test -e Makefile || /private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/bin/qmake -o Makefile /private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src/gui/gui.pro ) && make -f Makefile
       > WARNING: Failure to find: /private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src/gui/qt5gui_metatypes.json
       > make[2]: Entering directory '/private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src/gui'
       > /private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src/gui/qvkgen_wrapper.sh vulkan/vk.xml /private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/header.LGPL vulkan/qvulkanfunctions
       > make[2]: *** [Makefile:2749: vulkan/qvulkanfunctions.h] Segmentation fault: 11
       > make[2]: *** Deleting file 'vulkan/qvulkanfunctions.h'
       > make[2]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src/gui'
       > make[1]: *** [Makefile:533: sub-gui-make_first] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-qtbase-5.15.8.drv-3/qtbase-9cf586d/src'
       > make: *** [Makefile:54: sub-src-make_first] Error 2
       For full logs, run 'nix log /nix/store/s124k9ap6zsvyb98hbfh8d6d71g5mh5c-qtbase-5.15.8.drv'.
```
