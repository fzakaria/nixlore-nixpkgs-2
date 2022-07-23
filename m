From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sat, 23 Jul 2022 13:22:34 +0000
Message-ID: <181963.c1193125126@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1193125126
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a result when I execute `make check` on bash prompt:
```
$ make check
bash make_command.sh check
MACHTYPE: x86_64-apple-darwin21
BLE_VERSION: 0.4.0-devel3+1c7f7a1
BASH_VERSION: 3.2.57(1)-release
/Users/aiotter/repo/github.com/akinomyoga/ble.sh/out/lib/test-main.sh:54 ():
    ble/util/readlink f.txt
    [[ $ret != /* ]] && ret=${PWD%/}/$ret
--- 81028.ret.expect    2022-07-23 22:13:13.000000000 +0900
+++ 81028.ret.result    2022-07-23 22:13:13.000000000 +0900
@@ -1 +1 @@
-/tmp/blesh/501/80939.test/81028.d/ab/cd/ef/file.txt
+/private/tmp/blesh/501/80939.test/81028.d/ab/cd/link1/ef/file.txt

 94.7% [section] ble/main: 18/19 (1 fail, 0 crash, 0 skip)
/Users/aiotter/repo/github.com/akinomyoga/ble.sh/out/lib/test-util.sh:1445 (): ret=$BASHPID
--- 81194.ret.expect    2022-07-23 22:13:16.000000000 +0900
+++ 81194.ret.result    2022-07-23 22:13:16.000000000 +0900
@@ -1,2 +1 @@
--n 81194
-
+81194

/Users/aiotter/repo/github.com/akinomyoga/ble.sh/out/lib/test-util.sh:1452 (): [[ $BASHPID == $ppid ]]
--- 81202.exit.expect   2022-07-23 22:13:16.000000000 +0900
+++ 81202.exit.result   2022-07-23 22:13:16.000000000 +0900
@@ -1 +1 @@
-0
+1

 99.8% [section] ble/util: 1183/1185 (2 fail, 0 crash, 41 skip)
100.0% [section] ble/canvas/trace (relative:confine:measure-bbox): 5/5 (0 fail, 0 crash, 12 skip)
100.0% [section] ble/canvas/trace (cfuncs): 17/17 (0 fail, 0 crash, 1 skip)
100.0% [section] ble/canvas/trace (justify): 2/2 (0 fail, 0 crash, 22 skip)
100.0% [section] ble/canvas/trace-text: 11/11 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/textmap#update: 5/5 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/unicode/GraphemeCluster/c2break: 38/38 (0 fail, 0 crash, 34 skip)
---.-% [section] ble/unicode/GraphemeCluster/c2break (GraphemeBreakTest.txt): 0/0 (0 fail, 0 crash, 3251 skip)
100.0% [section] ble/decode: 33/33 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/edit: 2/2 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/syntax: 22/22 (0 fail, 0 crash, 0 skip)
100.0% [section] ble/complete: 7/7 (0 fail, 0 crash, 0 skip)
ble: The test log was saved to '/Users/aiotter/repo/github.com/akinomyoga/ble.sh/out/cache.d/501/test.20220723.221312.log'.
make: *** [check] Error 1
```
And this is a log created on building a derivation of this PR (quite long):
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/fw6nappbiz2p6h6d24aa8hx43bp94sg3-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/8269022kjb67pdc375mjcmnx0a5xhz3r-bash-5.1-p16/bin/bash
mkdir -p out
DEPENDENCIES_PHONY=1 DEPENDENCIES_OUTPUT=out/ble.dep DEPENDENCIES_TARGET=out/ble.sh FULLVER=0.4.0-devel3 \
  /nix/store/lmcw4d36hax9zshc54gv1pqkyvjhak08-gawk-5.1.1/bin/gawk -f make/mwg_pp.awk ble.pp >/dev/null
mkdir -p out/keymap
cp -p keymap/emacs.sh out/keymap/emacs.sh
cp -p keymap/vi.sh out/keymap/vi.sh
cp -p keymap/vi_digraph.sh out/keymap/vi_digraph.sh
cp -p keymap/vi_digraph.txt out/keymap/vi_digraph.txt
cp -p keymap/vi_test.sh out/keymap/vi_test.sh
mkdir -p out/lib
cp -p lib/init-term.sh out/lib/init-term.sh
cp -p lib/init-bind.sh out/lib/init-bind.sh
cp -p lib/init-cmap.sh out/lib/init-cmap.sh
/nix/store/lmcw4d36hax9zshc54gv1pqkyvjhak08-gawk-5.1.1/bin/gawk -f make/mwg_pp.awk lib/init-msys1.sh > out/lib/init-msys1.sh
cp -p lib/core-complete.sh out/lib/core-complete.sh
/nix/store/lmcw4d36hax9zshc54gv1pqkyvjhak08-gawk-5.1.1/bin/gawk -f make/mwg_pp.awk lib/core-syntax.sh > out/lib/core-syntax.sh
cp -p lib/core-test.sh out/lib/core-test.sh
cp -p lib/core-cmdspec.sh out/lib/core-cmdspec.sh
cp -p lib/core-debug.sh out/lib/core-debug.sh
cp -p lib/core-edit.ignoreeof-messages.txt out/lib/core-edit.ignoreeof-messages.txt
cp -p lib/core-decode.emacs-rlfunc.txt out/lib/core-decode.emacs-rlfunc.txt
cp -p lib/core-decode.vi_imap-rlfunc.txt out/lib/core-decode.vi_imap-rlfunc.txt
cp -p lib/core-decode.vi_nmap-rlfunc.txt out/lib/core-decode.vi_nmap-rlfunc.txt
cp -p lib/vim-surround.sh out/lib/vim-surround.sh
cp -p lib/vim-arpeggio.sh out/lib/vim-arpeggio.sh
cp -p lib/vim-airline.sh out/lib/vim-airline.sh
cp -p lib/test-main.sh out/lib/test-main.sh
cp -p lib/test-util.sh out/lib/test-util.sh
/nix/store/lmcw4d36hax9zshc54gv1pqkyvjhak08-gawk-5.1.1/bin/gawk -f make/mwg_pp.awk lib/test-canvas.sh > out/lib/test-canvas.sh
cp -p lib/test-decode.sh out/lib/test-decode.sh
cp -p lib/test-edit.sh out/lib/test-edit.sh
cp -p lib/test-syntax.sh out/lib/test-syntax.sh
cp -p lib/test-complete.sh out/lib/test-complete.sh
mkdir -p out/contrib
mkdir -p out/contrib/airline
mkdir -p out/contrib/config
mkdir -p out/contrib/integration
cp -p contrib/bash-preexec.bash out/contrib/bash-preexec.bash
cp -p contrib/fzf-completion.bash out/contrib/fzf-completion.bash
cp -p contrib/fzf-git.bash out/contrib/fzf-git.bash
cp -p contrib/fzf-initialize.bash out/contrib/fzf-initialize.bash
cp -p contrib/fzf-key-bindings.bash out/contrib/fzf-key-bindings.bash
cp -p contrib/prompt-defer.bash out/contrib/prompt-defer.bash
cp -p contrib/prompt-elapsed.bash out/contrib/prompt-elapsed.bash
cp -p contrib/prompt-git.bash out/contrib/prompt-git.bash
cp -p contrib/prompt-vim-mode.bash out/contrib/prompt-vim-mode.bash
cp -p contrib/airline/atomic.bash out/contrib/airline/atomic.bash
cp -p contrib/airline/dark.bash out/contrib/airline/dark.bash
cp -p contrib/airline/dark_minimal.bash out/contrib/airline/dark_minimal.bash
cp -p contrib/airline/google_dark.bash out/contrib/airline/google_dark.bash
cp -p contrib/airline/google_light.bash out/contrib/airline/google_light.bash
cp -p contrib/airline/landscape.bash out/contrib/airline/landscape.bash
cp -p contrib/airline/light.bash out/contrib/airline/light.bash
cp -p contrib/airline/minimalist.bash out/contrib/airline/minimalist.bash
cp -p contrib/airline/monochrome.bash out/contrib/airline/monochrome.bash
cp -p contrib/airline/solarized.bash out/contrib/airline/solarized.bash
cp -p contrib/airline/solarized_flood.bash out/contrib/airline/solarized_flood.bash
cp -p contrib/airline/term.bash out/contrib/airline/term.bash
cp -p contrib/airline/term_light.bash out/contrib/airline/term_light.bash
cp -p contrib/airline/transparent.bash out/contrib/airline/transparent.bash
cp -p contrib/airline/xtermlight.bash out/contrib/airline/xtermlight.bash
cp -p contrib/config/execmark.bash out/contrib/config/execmark.bash
cp -p contrib/integration/zoxide.bash out/contrib/integration/zoxide.bash
mkdir -p out/doc
cp -p README.md out/doc/README.md
cp -p README-ja_JP.md out/doc/README-ja_JP.md
cp -p LICENSE.md out/doc/LICENSE.md
cp -p docs/CONTRIBUTING.md out/doc/CONTRIBUTING.md
cp -p docs/ChangeLog.md out/doc/ChangeLog.md
cp -p docs/Release.md out/doc/Release.md
mkdir -p out/doc/contrib
cp -p contrib/LICENSE out/doc/contrib/LICENSE
cp -p contrib/README-ja.md out/doc/contrib/README-ja.md
cp -p contrib/README.md out/doc/contrib/README.md
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
check flags: SHELL=/nix/store/8269022kjb67pdc375mjcmnx0a5xhz3r-bash-5.1-p16/bin/bash VERBOSE=y check
bash make_command.sh check
ble.sh: insane environment: The command(s), `ps', not found. Check your environment variable PATH.
ble.sh: modified PATH=/usr/bin:/bin:/usr/sbin:/sbin:$PATH
ble.sh: insane environment: $USER is empty.
ble.sh: modified USER=_nixbld1
ble/term.sh: updating tput cache for TERM=xterm-256color... 
ble/term.sh: updating tput cache for TERM=xterm-256color... done
MACHTYPE: x86_64-apple-darwin17.7.0
BLE_VERSION: 0.4.0-devel3+a450775
BASH_VERSION: 5.1.16(1)-release
[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-main.sh:54[m: [91m
    ble/util/readlink f.txt
    [[ $ret != /* ]] && ret=${PWD%/}/$ret[m
--- 89905.ret.expect	2022-07-23 11:52:21.000000000 +0000
+++ 89905.ret.result	2022-07-23 11:52:21.000000000 +0000
@@ -1 +1 @@
-/tmp/blesh/301/89806.test/89905.d/ab/cd/ef/file.txt
+/private/tmp/blesh/301/89806.test/89905.d/ab/cd/link1/ef/file.txt

[31m 94.7%[m [section] ble/main: [31m18/19[m (1 fail, 0 crash, 0 skip)
/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh: line 685: warning: setlocale: LC_ALL: cannot change locale (en_US.utf8): No such file or directory
[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:785[m: [91mble/string#create-unicode-progress-bar  1 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñè  
+1  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:786[m: [91mble/string#create-unicode-progress-bar  2 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñé  
+2  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:787[m: [91mble/string#create-unicode-progress-bar  3 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñç  
+3  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:788[m: [91mble/string#create-unicode-progress-bar  4 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñå  
+4  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:789[m: [91mble/string#create-unicode-progress-bar  5 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñã  
+5  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:790[m: [91mble/string#create-unicode-progress-bar  6 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñä  
+6  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:791[m: [91mble/string#create-unicode-progress-bar  7 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñâ  
+7  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:792[m: [91mble/string#create-unicode-progress-bar  8 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñà  
+*  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:793[m: [91mble/string#create-unicode-progress-bar  9 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñà‚ñè 
+*1 

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:794[m: [91mble/string#create-unicode-progress-bar 15 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñà‚ñâ 
+*7 

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:795[m: [91mble/string#create-unicode-progress-bar 16 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñà‚ñà 
+** 

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:796[m: [91mble/string#create-unicode-progress-bar 17 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñà‚ñà‚ñè
+**1

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:797[m: [91mble/string#create-unicode-progress-bar 24 24 3[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñà‚ñà‚ñà
+***

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:798[m: [91mble/string#create-unicode-progress-bar  0 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñà   
+*   

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:799[m: [91mble/string#create-unicode-progress-bar  1 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-[7m‚ñè[27m‚ñè  
+[7m1[27m1  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:800[m: [91mble/string#create-unicode-progress-bar  2 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-[7m‚ñé[27m‚ñé  
+[7m2[27m2  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:801[m: [91mble/string#create-unicode-progress-bar  3 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-[7m‚ñç[27m‚ñç  
+[7m3[27m3  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:802[m: [91mble/string#create-unicode-progress-bar  4 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-[7m‚ñå[27m‚ñå  
+[7m4[27m4  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:803[m: [91mble/string#create-unicode-progress-bar  5 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-[7m‚ñã[27m‚ñã  
+[7m5[27m5  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:804[m: [91mble/string#create-unicode-progress-bar  6 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-[7m‚ñä[27m‚ñä  
+[7m6[27m6  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:805[m: [91mble/string#create-unicode-progress-bar  7 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-[7m‚ñâ[27m‚ñâ  
+[7m7[27m7  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:806[m: [91mble/string#create-unicode-progress-bar  8 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
- ‚ñà  
+ *  

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:807[m: [91mble/string#create-unicode-progress-bar  9 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
- [7m‚ñè[27m‚ñè 
+ [7m1[27m1 

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:808[m: [91mble/string#create-unicode-progress-bar 15 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
- [7m‚ñâ[27m‚ñâ 
+ [7m7[27m7 

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:809[m: [91mble/string#create-unicode-progress-bar 16 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-  ‚ñà 
+  * 

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:810[m: [91mble/string#create-unicode-progress-bar 17 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-  [7m‚ñè[27m‚ñè
+  [7m1[27m1

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:811[m: [91mble/string#create-unicode-progress-bar 24 24 4 unlimited[m
--- 89989.ret.expect	2022-07-23 11:52:22.000000000 +0000
+++ 89989.ret.result	2022-07-23 11:52:22.000000000 +0000
@@ -1 +1 @@
-‚ñà   
+*   

/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh: line 827: warning: setlocale: LC_ALL: cannot change locale (en_US.utf8): No such file or directory
[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1445[m: [91mret=$BASHPID[m
--- 90130.ret.expect	2022-07-23 11:52:24.000000000 +0000
+++ 90130.ret.result	2022-07-23 11:52:24.000000000 +0000
@@ -1,2 +1 @@
--n 90130
-
+90130

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1452[m: [91m[[ $BASHPID == $ppid ]][m
--- 90135.exit.expect	2022-07-23 11:52:24.000000000 +0000
+++ 90135.exit.result	2022-07-23 11:52:24.000000000 +0000
@@ -1 +1 @@
-0
+1

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1811[m: [91mble/util/s2c Œº[m
--- 90241.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90241.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-956
+206

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1812[m: [91mble/util/c2s 956[m
--- 90241.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90241.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-Œº
+\u03BC

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1813[m: [91mble/util/s2c „ÅÇ[m
--- 90241.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90241.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-12354
+227

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1814[m: [91mble/util/c2s 12354[m
--- 90241.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90241.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-„ÅÇ
+\u3042

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1818[m: [91mble/util/s2c ŒºŒΩ[m
--- 90241.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90241.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-956
+206

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1819[m: [91mble/util/s2c „ÅÇ„ÅÑ„ÅÜ[m
--- 90241.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90241.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-12354
+227

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1823[m: [91mble/util/c2s.cached 956[m
--- 90241.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90241.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-Œº
+\u03BC

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1824[m: [91mble/util/c2s.cached 12354[m
--- 90241.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90241.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-„ÅÇ
+\u3042

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1851[m: [91mble/util/s2chars „ÅÇ„ÅÑ„ÅÜ; ret="${ret[*]}"[m
--- 90261.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90261.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-12354 12356 12358
+227 129 130 227 129 132 227 129 134

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1852[m: [91mble/util/chars2s 12354 12356 12358[m
--- 90261.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90261.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-„ÅÇ„ÅÑ„ÅÜ
+\u3042\u3044\u3046

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1857[m: [91mble/util/s2chars Œº; ret="${ret[*]}"[m
--- 90261.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90261.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-956
+206 188

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1858[m: [91mble/util/s2chars „ÅÇ; ret="${ret[*]}"[m
--- 90261.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90261.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-12354
+227 129 130

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1862[m: [91mble/util/chars2s 956[m
--- 90261.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90261.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-Œº
+\u03BC

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1863[m: [91mble/util/chars2s 12354[m
--- 90261.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90261.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-„ÅÇ
+\u3042

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1870[m: [91mble/util/c2keyseq 956[m
--- 90275.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90275.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-Œº
+\u03BC

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1871[m: [91mble/util/chars2keyseq 956[m
--- 90275.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90275.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-Œº
+\u03BC

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1872[m: [91mble/util/keyseq2chars 'Œº'; ret="${ret[*]}"[m
--- 90275.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90275.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-956
+206 188

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1873[m: [91mble/util/chars2keyseq 98 956 99[m
--- 90275.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90275.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-bŒºc
+b\u03BCc

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1874[m: [91mble/util/keyseq2chars 'bŒºc'; ret="${ret[*]}"[m
--- 90275.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90275.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-98 956 99
+98 206 188 99

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1870[m: [91mble/util/c2keyseq 12354[m
--- 90275.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90275.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-„ÅÇ
+\u3042

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1871[m: [91mble/util/chars2keyseq 12354[m
--- 90275.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90275.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-„ÅÇ
+\u3042

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1872[m: [91mble/util/keyseq2chars '„ÅÇ'; ret="${ret[*]}"[m
--- 90275.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90275.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-12354
+227 129 130

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1873[m: [91mble/util/chars2keyseq 98 12354 99[m
--- 90275.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90275.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-b„ÅÇc
+b\u3042c

[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-util.sh:1874[m: [91mble/util/keyseq2chars 'b„ÅÇc'; ret="${ret[*]}"[m
--- 90275.ret.expect	2022-07-23 11:52:26.000000000 +0000
+++ 90275.ret.result	2022-07-23 11:52:26.000000000 +0000
@@ -1 +1 @@
-98 12354 99
+98 227 129 130 99

[31m 95.6%[m [section] ble/util: [31m1161/1214[m (53 fail, 0 crash, 12 skip)
[32m100.0%[m [section] ble/canvas/trace (relative:confine:measure-bbox): [32m5/5[m (0 fail, 0 crash, 12 skip)
[32m100.0%[m [section] ble/canvas/trace (cfuncs): [32m17/17[m (0 fail, 0 crash, 1 skip)
[32m100.0%[m [section] ble/canvas/trace (justify): [32m2/2[m (0 fail, 0 crash, 22 skip)
[1m/private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-canvas.sh:303[m: [91mble/canvas/trace-text "„Åì„Çå„ÅØÊó•Êú¨Ë™û„ÅÆÊñáÁ´†";ret="$x,$y,$ret"[m
--- 90309.ret.expect	2022-07-23 11:52:27.000000000 +0000
+++ 90309.ret.result	2022-07-23 11:52:27.000000000 +0000
@@ -1,2 +1,3 @@
-2,2,„Åì„Çå„ÅØ
-Êó•Êú¨Ë™û„ÅÆÊñáÁ´†
+10,2,„[7mM-^A(B[m
+[7mM-^S(B[m„[7mM-^B(B[m
+[7mM-^L(B[m„[7mM-^A(B[mØ

... (omitted because it is too long)

[31m 76.3%[m [section] ble/unicode/GraphemeCluster/c2break (GraphemeBreakTest.txt): [31m2481/3251[m (770 fail, 0 crash, 0 skip)
[32m100.0%[m [section] ble/decode: [32m33/33[m (0 fail, 0 crash, 0 skip)
[32m100.0%[m [section] ble/edit: [32m2/2[m (0 fail, 0 crash, 0 skip)
[32m100.0%[m [section] ble/syntax: [32m22/22[m (0 fail, 0 crash, 0 skip)
[32m100.0%[m [section] ble/complete: [32m7/7[m (0 fail, 0 crash, 0 skip)
ble: The test log was saved to '[34m/private/tmp/nix-build-ble.sh.drv-0/source/out/cache.d/301/test.20220723.115221.log(B[m'.
make: *** [GNUmakefile:206: check] Error 1
```
Executed `bash --version` on both environments:
```bash
# Local environment which run `make check`. I just noticed that it is too old.
$ bash --version
GNU bash, version 3.2.57(1)-release (x86_64-apple-darwin21)
Copyright (C) 2007 Free Software Foundation, Inc.

# Getting into nix environment
$ nix develop local#blesh
$ runHook preCheck
$ bash --version
GNU bash, version 5.1.16(1)-release (x86_64-apple-darwin17.7.0)
Copyright (C) 2020 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>

This is free software; you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
```
**EDIT**: Sorry, I remembered that I'm using a bash which is outside of PATH as a login shell.
`echo $BASH_VERSION` printed `5.1.16(1)-release`, so the bash version is the same on both environments.

Oh I just noticed that the bash version is already printed in log😆
