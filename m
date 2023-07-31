From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: disable fortify3 hardening flag
Date: Mon, 31 Jul 2023 01:34:49 +0000
Message-ID: <246134.c1657367103@nixpkgs.nixlore.dev>
In-Reply-To: <246134@nixpkgs.nixlore.dev>
References: <246134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246134#issuecomment-1657367103
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue seems to be a bug in fakechroot; its shim of `__readlinkat_chk` seems to call the next readlinkat with a buffer size of `FAKECHROOT_PATH_MAX-1`, but with the buflen equivalent to the smaller buffer.
>
> The smallest reproducer is:
>
> ```
> #include <unistd.h>
> #include <stdlib.h>
> #include <stdio.h>
> 
> int main(int argc, char **argv) {
>     char foo[4];
>     readlink("/run/current-system", foo, atoi(argv[1]));
>     return 0;
> }
> ```
>
> Compile `cc -O1 -D_FORTIFY_SOURCE=2 -o crash crash.c`.
>
> Call as either `./crash 4` (should not crash), `./crash 5` (should crash!), or `FAKECHROOT_EXCLUDE_PATH=/dev:/proc:/sys:/nix/store/:/run fakechroot chroot . ./crash 4` (crashes, shouldn't.)
>
> (Thanks @yorickvP for helping out!)

@puckipedia thank you for taking time looking into this !

It looks like compiler bug to me
```c
int main(int argc, char **argv) {
    char foo[4];
    readlink("/run/current-system", foo, 4);
    return 0;
}
```
```
FAKECHROOT_EXCLUDE_PATH=/dev:/proc:/sys:/nix/store/:/run fakechroot chroot . ./crash
```
doesn't crash
