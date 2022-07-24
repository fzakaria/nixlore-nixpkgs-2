From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sun, 24 Jul 2022 15:53:43 +0000
Message-ID: <181963.c1193345812@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1193345812
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akinomyoga Thanks for your fix! I have updated the locale to `en_US.UTF-8` (thanks to @SuperSandro2000), almost all the errors have gone while building the derivation, but there still remains one regarding to `readlink`.

```
running tests
check flags: SHELL=/nix/store/8269022kjb67pdc375mjcmnx0a5xhz3r-bash-5.1-p16/bin/bash VERBOSE=y check
bash make_command.sh check
ble.sh: insane environment: The command(s), `ps', not found. Check your environment variable PATH.
ble.sh: modified PATH=/usr/bin:/bin:/usr/sbin:/sbin:$PATH
ble.sh: insane environment: $USER is empty.
ble.sh: modified USER=_nixbld1
ble/term.sh: updating tput cache for TERM=xterm-256color... done
MACHTYPE: x86_64-apple-darwin17.7.0
BLE_VERSION: 0.4.0-devel3+0b95d5d
BASH_VERSION: 5.1.16(1)-release
locale: LANG=en_US.UTF-8 LC_ALL= LC_COLLATE=C
/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-main.sh:54:
    ble/util/readlink f.txt
    [[ $ret != /* ]] && ret=${PWD%/}/$ret
--- 39858.ret.expect    2022-07-24 15:32:44.000000000 +0000
+++ 39858.ret.result    2022-07-24 15:32:44.000000000 +0000
@@ -1 +1 @@
-/tmp/blesh/301/39761.test/39858.d/ab/cd/ef/file.txt
+/private/tmp/blesh/301/39761.test/39858.d/ab/cd/ef/file.txt

 94.7% [section] ble/main: 18/19 (1 fail, 0 crash, 0 skip)
/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh: line 685: warning: setlocale: LC_ALL: cannot change locale (en_US.utf8): No such file or directory
/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh: line 827: warning: setlocale: LC_ALL: cannot change locale (en_US.utf8): No such file or directory
100.0% [section] ble/util: 1214/1214 (0 fail, 0 crash, 12 skip)
100.0% [section] ble/canvas/trace (relative:confine:measure-bbox): 5/5 (0 fail, 0 crash, 12 skip)
100.0% [section] ble/canvas/trace (cfuncs): 17/17 (0 fail, 0 crash, 1 skip)
100.0% [section] ble/canvas/trace (justify): 2/2 (0 fail, 0 crash, 22 skip)
100.0% [section] ble/canvas/trace-text: 11/11 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/textmap#update: 5/5 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/unicode/GraphemeCluster/c2break: 72/72 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/unicode/GraphemeCluster/c2break (GraphemeBreakTest.txt): 3251/3251 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/decode: 33/33 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/edit: 2/2 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/syntax: 22/22 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/complete: 7/7 (0 fail, 0 crash, 0 skip)
ble: The test log was saved to '/private/tmp/nix-build-ble.sh.drv-0/source/out/cache.d/301/test.20220724.153244.log(B'.
make: *** [GNUmakefile:206: check] Error 1
```

The same check is errored out both on usual environment of macOS and while building nix derivation.

This build is on https://github.com/akinomyoga/ble.sh/commit/0b95d5d900b79a63e7f0834da5aa7276b8332a44, and I made it sure that the change introduced https://github.com/akinomyoga/ble.sh/commit/fa955c1ac21dab48ea8104819dea0d5d35434a28 is actually in ble.pp.
