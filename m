From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libschrift: init at 0.9.1
Date: Sun, 20 Dec 2020 22:33:09 +0000
Message-ID: <107285.c748680322@nixpkgs.nixlore.dev>
In-Reply-To: <107285@nixpkgs.nixlore.dev>
References: <107285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107285#issuecomment-748680322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107285` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libschrift
```
building
cc -Os -std=c99 -pedantic -Wall -Wextra -Wconversion -I./  -c -o schrift.o schrift.c
schrift.c:794:43: warning: implicit conversion loses integer precision: 'unsigned long' to 'uint_fast32_t' (aka 'unsigned int') [-Wshorten-64-to-32]
        if ((startCode = getu16(font, startCodes + segIdxX2)) > shortCode)
                         ~~~~~~       ~~~~~~~~~~~^~~~~~~~~~
schrift.c:796:34: warning: implicit conversion loses integer precision: 'unsigned long' to 'uint_fast32_t' (aka 'unsigned int') [-Wshorten-64-to-32]
        idDelta = getu16(font, idDeltas + segIdxX2);
                  ~~~~~~       ~~~~~~~~~^~~~~~~~~~
schrift.c:797:52: warning: implicit conversion loses integer precision: 'unsigned long' to 'uint_fast32_t' (aka 'unsigned int') [-Wshorten-64-to-32]
        if (!(idRangeOffset = getu16(font, idRangeOffsets + segIdxX2))) {
                              ~~~~~~       ~~~~~~~~~~~~~~~^~~~~~~~~~
schrift.c:803:55: warning: implicit conversion loses integer precision: 'unsigned long' to 'uint_fast32_t' (aka 'unsigned int') [-Wshorten-64-to-32]
        idOffset = idRangeOffsets + segIdxX2 + idRangeOffset + 2U * (unsigned int) (shortCode - startCode);
                 ~ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
schrift.c:1229:37: warning: implicit conversion loses integer precision: 'unsigned int' to 'uint_fast16_t' (aka 'unsigned short') [-Wconversion]
                        transform_points(outl->numPoints - basePoint, outl->points + basePoint, local);
                        ~~~~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~^~~~~~~~~~~
5 warnings generated.
ar rc libschrift.a schrift.o
ranlib libschrift.a
ld: unknown option: --whole-archive
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
