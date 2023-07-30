From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: disable fortify3 hardening flag
Date: Sun, 30 Jul 2023 11:08:50 +0000
Message-ID: <246134.c1657110446@nixpkgs.nixlore.dev>
In-Reply-To: <246134@nixpkgs.nixlore.dev>
References: <246134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246134#issuecomment-1657110446
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be a bug in fakechroot; its shim of `__readlinkat_chk` seems to call the next readlinkat with a buffer size of `FAKECHROOT_PATH_MAX-1`, but with the buflen equivalent to the smaller buffer.

The smallest reproducer is:
```
#include <unistd.h>
#include <stdlib.h>
#include <stdio.h>

int main(int argc, char **argv) {
    char foo[4];
    readlink("/run/current-system", foo, atoi(argv[1]));
    return 0;
}
```
Compile `cc -O1 -D_FORTIFY_SOURCE=2 -o crash crash.c`.

Call as either `./crash 4` (should not crash), `./crash  5` (should crash!), or `FAKECHROOT_EXCLUDE_PATH=/dev:/proc:/sys:/nix/store/:/run fakechroot chroot . ./crash 4` (crashes, shouldn't.)

(Thanks @yorickvP for helping out!)
