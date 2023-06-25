From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing pkgsMusl.haskell.compiler.ghc927 to .ghc945: segmentation fault with hsc2hs-created executable
Date: Sun, 25 Jun 2023 21:10:10 +0000
Message-ID: <239357.c1606262175@nixpkgs.nixlore.dev>
In-Reply-To: <239357@nixpkgs.nixlore.dev>
References: <239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239357#issuecomment-1606262175
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a fourth step, I examined the C code produced by `hsc2hs` for `Lib.hsc`. I could not work out how to do that after the segmentation fault, but on the GHC 9.2.7 version, the code was unremarkable and I would not expect it to differ materially on the GHC 9.4.5 version:

`Lib_hsc_make.c`:
~~~c
#include "/nix/store/z7z6kw76wnp86r7k9srxzkl3aaa7nn6r-ghc-musl-9.2.7/lib/ghc-9.2.7/template-hsc.h"

int main (void)
{
    hsc_line (1, "app/Lib.hsc");
    hsc_fputs ("", hsc_stdout());
    hsc_fputs ("-- This *.hsc files does not use any of the features of hsc2hs.\n"
           "", hsc_stdout());
    hsc_fputs ("\n"
           "module Lib\n"
           "  ( magicInteger\n"
           "  ) where\n"
           "\n"
           "magicInteger :: Int\n"
           "magicInteger = 13\n"
           "", hsc_stdout());
    return 0;
}
~~~

`Lib_hsc_utils.c`:
~~~c
#include "/nix/store/z7z6kw76wnp86r7k9srxzkl3aaa7nn6r-ghc-musl-9.2.7/lib/ghc-9.2.7/template-hsc.h"

#include <stddef.h>
#include <string.h>
#include <stdio.h>
#include <stdarg.h>
#include <ctype.h>

int hsc_printf(const char *format, ...) {
    int r;
    va_list argp;
    va_start(argp, format);
    r = vprintf(format, argp);
    va_end(argp);
    return r;
}

int hsc_toupper(int c) {
    return toupper(c);
}

int hsc_tolower(int c) {
    return tolower(c);
}

int hsc_putchar(int c) {
    return putchar(c);
}

int hsc_fputs(const char *s, void *stream) {
    return fputs(s, (FILE *)stream);
}

void *hsc_stdout(void) {
    return (void *)stdout;
}
~~~
