From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: fix building foreign toolchain on aarch64-darwin
Date: Sun, 19 Feb 2023 13:55:01 +0000
Message-ID: <217058.c1435995613@nixpkgs.nixlore.dev>
In-Reply-To: <217058@nixpkgs.nixlore.dev>
References: <217058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217058#issuecomment-1435995613
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, at least on my machine (Ventura, aarch64), simavr remains broken 😿 - this time for a different reason, though:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/6w1m19cq4zznp4ghk1razp0jzllh2azw-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
removing aarch64_apple_darwin-specific flags from NIX_CFLAGS_COMPILE for avr
removing aarch64_apple_darwin-specific flags from NIX_LDFLAGS for avr
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/xfk7j0rm418licc1f0g3k4638i829pc8-bash-5.2-p15/bin/bash DESTDIR=\$\(out\) PREFIX= AVR_ROOT=/nix/store/ajlvrm6m1nfgfsw7kfdym3af56yj5shk-avr-libc-avr-2.1.0/avr SIMAVR_VERSION=1.7 AVR=avr-
make -C simavr RELEASE=0
make[1]: Entering directory '/private/tmp/nix-build-simavr-1.7.drv-0/source/simavr'
/nix/store/xfk7j0rm418licc1f0g3k4638i829pc8-bash-5.2-p15/bin/bash: line 1: git: command not found
../Makefile.common:56: *** Please install avr-gcc: port install avr-gcc avr-libc.  Stop.
make[1]: Leaving directory '/private/tmp/nix-build-simavr-1.7.drv-0/source/simavr'
make: *** [Makefile:18: build-simavr] Error 2
```
(so tl;dr avr-gcc builds, but doesn't work due to that flags-thingie; simavr doesn't build)
