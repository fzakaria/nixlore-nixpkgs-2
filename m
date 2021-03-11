From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Thu, 11 Mar 2021 22:34:01 +0000
Message-ID: <114628.c797094867@nixpkgs.nixlore.dev>
In-Reply-To: <114628@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#issuecomment-797094867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My current understanding is that Cosmopolitan needs a compiler that _targets_ x86_64-linux to operate. (see [this article](https://justine.lol/cosmopolitan/windows-compiling.html) about Windows) So maybe we can use one of our cross compilers? Can someone on Darwin check out my branch at [https://github.com/lourkeur/nixpkgs/tree/crossmopolitan](https://github.com/lourkeur/nixpkgs/tree/crossmopolitan?rgh-link-date=2021-03-08T20%3A52%3A50Z)? @tomberek if that fails probably remove it from `meta.platforms` for now.
> 
> Maybe at some point Cosmopolitan will become self-hosting, but atm we have to work within these parameters.

```
build/getcompile: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/gdb: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/actuallynice: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/realify.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/findtmp: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/bash"
build/bochs-scriptable: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/bochs-debugger: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/sanitycheck: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/ssh: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/getccversion: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/catcode: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/includeall: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/hello: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/htags: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
building
build flags: -j4 -l4 SHELL=/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/bash SHELL=/bin/sh AS=x86_64-unknown-linux-gnu-as CC=x86_64-unknown-linux-gnu-gcc GCC=x86_64-unknown-linux-gnu-gcc CXX=x86_64-unknown-linux-gnu-g++ LD=x86_64-unknown-linux-gnu-ld OBJCOPY=x86_64-unknown-linux-gnu-objcopy MKDIR=mkdir\ -p
♥cosmo
build/getccversion: line 22: third_party/gcc/unbundle.sh: No such file or directory
building of '/nix/store/sjrml1yh69366gggcvs8c2vhiwfq4jdd-cosmopolitan-unstable-20210228-x86_64-unknown-linux-gnu.drv' timed out after 600 seconds of silence
error: build of '/nix/store/sjrml1yh69366gggcvs8c2vhiwfq4jdd-cosmopolitan-unstable-20210228-x86_64-unknown-linux-gnu.drv' failed
```
