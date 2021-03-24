From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Wed, 24 Mar 2021 22:02:22 +0000
Message-ID: <112434.c806214149@nixpkgs.nixlore.dev>
In-Reply-To: <112434@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#issuecomment-806214149
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pyvex` fails to build on macos 10.14. Manages to build `libvex` with clang, but then tries to resort to gcc for `libpyvex`:

```
Building libpyvex
gcc -c -g -O2 -Wall -shared -fPIC -std=c99 -I "/private/tmp/nix-build-python3.8-pyvex-9.0.6281.drv-0/pyvex-9.0.6281/vex/pub" pyvex.c
gcc -c -g -O2 -Wall -shared -fPIC -std=c99 -I "/private/tmp/nix-build-python3.8-pyvex-9.0.6281.drv-0/pyvex-9.0.6281/vex/pub" logging.c
gcc -c -g -O2 -Wall -shared -fPIC -std=c99 -I "/private/tmp/nix-build-python3.8-pyvex-9.0.6281.drv-0/pyvex-9.0.6281/vex/pub" analysis.c
/bin/sh: gcc: command not found
make: *** [Makefile:40: pyvex.o] Error 127
make: *** Waiting for unfinished jobs....
/bin/sh: gcc: command not found
make: *** [Makefile:40: logging.o] Error 127
/bin/sh: gcc: command not found
make: *** [Makefile:40: analysis.o] Error 127

```
