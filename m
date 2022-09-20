From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inklingreader: init at unstable-2017-09-07
Date: Tue, 20 Sep 2022 10:07:25 +0000
Message-ID: <191982.rc975152290@nixpkgs.nixlore.dev>
In-Reply-To: <191982.patch.ffea2d42c0e7@nixpkgs.nixlore.dev>
References: <191982@nixpkgs.nixlore.dev> <191982.patch.ffea2d42c0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191982#discussion_r975152290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/inklingreader/default.nix b/pkgs/tools/misc/inklingreader/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/roelj/inklingreader";
> +    description = "A GNU/Linux-friendly version of the Wacom Inkling SketchManager";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ totoroot ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.linux;
```
```
checking for librsvg-2.0... yes
checking for cairo... yes
checking for libusb-1.0... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: executing depfiles commands
building
build flags: SHELL=/nix/store/5rn7dzn68z4ap9srkwzvjjdvrwjam8ga-bash-5.1-p16/bin/bash
  CC       src/main.o
  CC       src/gui/mainwindow.o
src/gui/mainwindow.c:417:24: warning: cast to smaller integer type 'FileActions' from 'void *' [-Wvoid-pointer-to-enum-cast]
  FileActions action = (FileActions)data;
                       ^~~~~~~~~~~~~~~~~
1 warning generated.
  CC       src/converters/svg.o
  CC       src/converters/png.o
  CC       src/converters/json.o
  CC       src/converters/pdf.o
  CC       src/converters/csv.o
  CC       src/parsers/wpi.o
  CC       src/high/conversion.o
  CC       src/datatypes/configuration.o
  CC       src/optimizers/point-reduction.o
  CC       src/usb/online-mode.o
src/usb/online-mode.c:6:10: fatal error: 'linux/input.h' file not found
#include <linux/input.h>
         ^~~~~~~~~~~~~~~
1 error generated.
make: *** [Makefile:550: src/usb/online-mode.o] Error 1
```
