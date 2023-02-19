From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: fix building foreign toolchain on aarch64-darwin
Date: Sun, 19 Feb 2023 15:00:57 +0000
Message-ID: <217058.c1436011388@nixpkgs.nixlore.dev>
In-Reply-To: <217058@nixpkgs.nixlore.dev>
References: <217058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217058#issuecomment-1436011388
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes - here's the entire output, to be 100% sure:
```
~/Projects/nixpkgs [0s|15:56:44]
; gh repo set-default https://github.com/NixOS/nixpkgs                                                                                                                
✓ Set NixOS/nixpkgs as the default repository for the current directory

~/Projects/nixpkgs [1s|15:56:54]
; gh pr checkout 217058                                                                                                                                             
remote: Enumerating objects: 459, done.
remote: Counting objects: 100% (244/244), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 459 (delta 240), reused 240 (delta 240), pack-reused 215
Receiving objects: 100% (459/459), 345.90 KiB | 3.89 MiB/s, done.
Resolving deltas: 100% (310/310), completed with 133 local objects.
From https://github.com/NixOS/nixpkgs
 * [new ref]                 refs/pull/217058/head -> gcc-12-fix-cross-on-aarch64-darwin
Previous HEAD position was f47ea8fbf7e Merge pull request #216855 from thiagokokada/build-graalvm-allow-override
Switched to branch 'gcc-12-fix-cross-on-aarch64-darwin'

~/Projects/nixpkgs [3s|15:56:59]
; nix build .#simavr                                                                                                                                                
error: builder for '/nix/store/vdhp6m366jwfyk39arjyhpw0qs6i53qq-simavr-1.7.drv' failed with exit code 2;
       last 10 log lines:
       > removing aarch64_apple_darwin-specific flags from NIX_LDFLAGS for avr
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/xfk7j0rm418licc1f0g3k4638i829pc8-bash-5.2-p15/bin/bash DESTDIR=\$\(out\) PREFIX= AVR_ROOT=/nix/store/ajlvrm6m1nfgfsw7kfdym3af56yj5shk-avr-libc-avr-2.1.0/avr SIMAVR_VERSION=1.7 AVR=avr-
       > make -C simavr RELEASE=0
       > make[1]: Entering directory '/private/tmp/nix-build-simavr-1.7.drv-0/source/simavr'
       > /nix/store/xfk7j0rm418licc1f0g3k4638i829pc8-bash-5.2-p15/bin/bash: line 1: git: command not found
       > ../Makefile.common:56: *** Please install avr-gcc: port install avr-gcc avr-libc.  Stop.
       > make[1]: Leaving directory '/private/tmp/nix-build-simavr-1.7.drv-0/source/simavr'
       > make: *** [Makefile:18: build-simavr] Error 2
       For full logs, run 'nix log /nix/store/vdhp6m366jwfyk39arjyhpw0qs6i53qq-simavr-1.7.drv'.                                                                                                            
```
I think the error message kinda-sorta makes sense, because simavr seems to be hard-coded to fail if `avr-gcc` is not present at the typical locations (https://github.com/buserror/simavr/blob/7003af00df0f89a38898896fe536c5f15ae4ef1a/Makefile.common#L48) 🤔
