From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] GNOME updates 2023-07-04
Date: Sat, 08 Jul 2023 15:49:27 +0000
Message-ID: <241586.c1627386243@nixpkgs.nixlore.dev>
In-Reply-To: <241586@nixpkgs.nixlore.dev>
References: <241586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241586#issuecomment-1627386243
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is downfall from us passing `-lm` to `NIX_CFLAGS_COMPILE`:
```
Running compile:
Working directory:  /build/gegl-0.4.46/build/meson-private/tmpruwqel_w
Command line:  clang /build/gegl-0.4.46/build/meson-private/tmpruwqel_w/testfile.c -o /build/gegl-0.4.46/build/meson-private/tmpruwqel_w/output.obj -c -D_FILE_OFFSET_BITS=64 -O0 -Werror=implicit-function-declaration -Werror=unknown-warning-option -Werror=unused-command-line-argument -Werror=ignored-optimization-argument -std=gnu11 

Code:
 
        #include <umfpack.h>
        int main(void) {
            /* If it's not defined as a macro, try to use as a symbol */
            #ifndef umfpack_dl_solve
                umfpack_dl_solve;
            #endif
            return 0;
        }
Compiler stdout:
 
Compiler stderr:
 clang-11: error: -lm: 'linker' input unused [-Werror,-Wunused-command-line-argument]

Header "umfpack.h" has symbol "umfpack_dl_solve" : NO 
```
