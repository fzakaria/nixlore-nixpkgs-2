From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Sun, 18 Dec 2022 03:53:29 +0000
Message-ID: <197185.c1356656342@nixpkgs.nixlore.dev>
In-Reply-To: <197185@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#issuecomment-1356656342
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius Indeed, `nix-build -A faustStk` fails on master (9f0ebc3f631) with the following output:
```
bass.cpp:13673:10: fatal error: bass.h: No such file or directory
13673 | #include <bass.h>
      |          ^~~~~~~~
compilation terminated.
make: *** [Makefile:223: bass.o] Error 1
error: builder for '/nix/store/367six8x2dcgva3c97w32x240bimly44-faustPhhysicalModeling-2.20.2.drv' failed with exit code 2;
       last 10 log lines:
       >          end prepare2 (duration : 6.91414e-05)
       >
       >         end compileMultiSignal (duration : 0.069227)
       >
       > end generateCode (duration : 0.10184)
       > bass.cpp:13673:10: fatal error: bass.h: No such file or directory
       > 13673 | #include <bass.h>
       >       |          ^~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:223: bass.o] Error 1
       For full logs, run 'nix log /nix/store/367six8x2dcgva3c97w32x240bimly44-faustPhhysicalModeling-2.20.2.drv'.

```
