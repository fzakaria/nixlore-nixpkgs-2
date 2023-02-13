From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cppcheck "Failed to load std.cfg"
Date: Mon, 13 Feb 2023 04:27:14 +0000
Message-ID: <215462.c1427326070@nixpkgs.nixlore.dev>
In-Reply-To: <215462@nixpkgs.nixlore.dev>
References: <215462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215462#issuecomment-1427326070
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by https://github.com/NixOS/nixpkgs/commit/e35051ad37f117ef27b23cf86c89aad222910445 which is just a version upgrade to 2.10 from 2.9.3

It effects all `cppcheck` usage in Nixpkgs. The `rsstail` package is effected by this, and you can see the following bisect of `e35051ad37f117ef27b23cf86c89aad222910445` and the prior commit `50e4dbf35b95fd2b96718b656ebcbc6f9fa3a4ab` shows that rsstail fails to build when using the newer 2.10 version of cppcheck
```
user: matthew 🌐 swordfish in ~ took 14s 
❯ nix build github:nixos/nixpkgs/50e4dbf35b95fd2b96718b656ebcbc6f9fa3a4ab#rsstail

user: matthew 🌐 swordfish in ~ took 15s 
❯ nix build github:nixos/nixpkgs/e35051ad37f117ef27b23cf86c89aad222910445#rsstail
error: builder for '/nix/store/2vy1zfvn4r28dfd1k8l6888valq7mi3l-rsstail-2.1.drv' failed with exit code 2;
       last 10 log lines:
       > no configure script, doing nothing
       > building
       > build flags: -j32 SHELL=/nix/store/qqa28hmysc23yy081d178jfd9a1yk8aw-bash-5.2-p15/bin/bash prefix=\$\(out\)
       > gcc -O3 -Wall -DVERSION=\"2.1\" -g   -c -o r2t.o r2t.c
       > gcc -Wall -W r2t.o -lmrss -g -o rsstail
       > running tests
       > check flags: -j32 SHELL=/nix/store/qqa28hmysc23yy081d178jfd9a1yk8aw-bash-5.2-p15/bin/bash prefix=\$\(out\) VERBOSE=y check
       > cppcheck -v --enable=all --std=c++11 --inconclusive -I. . 2> err.txt
       > cppcheck: Failed to load library configuration file 'std.cfg'. File not found
       > make: *** [Makefile:39: check] Error 1
       For full logs, run 'nix log /nix/store/2vy1zfvn4r28dfd1k8l6888valq7mi3l-rsstail-2.1.drv'.
```
