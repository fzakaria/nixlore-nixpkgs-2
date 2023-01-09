From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Mon, 09 Jan 2023 12:43:02 +0000
Message-ID: <207135.c1375571251@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1375571251
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problems weren't caused by new symbols appearing in libgcc.

Sure, the problem only happens when `gcc` tries to use them. And new symbols are added specifically to use them by gcc. Usually in the same commit. Either by default or in special modes. The problem is that you can't easily predict if they will be used.

> [-mfp16-format] is [off by default](https://gcc.gnu.org/onlinedocs/gcc/Half-Precision.html).

That is an arm-specific flag. I posted the diff from x86_64 machines. There you might end up using those symbols without extra effort:
```
# on gcc-12
$ printf "int f(_Float16 a, _Float16 b) { return a == b; }" | gcc -S -x c -c - -o - | fgrep hf
        .globl  __extendhfsf2
        call    __extendhfsf2
        call    __extendhfsf2
        call    __extendhfsf2
        call    __extendhfsf2
```
Sure, in this specific case it will be used only by code that mentions `_Float16`. It might sound niche, but both `glibc` (`strtof16()`) and libstdc++ (`<cmath>, `<complex>`) do use it.

Why the final linkage doe not fail on `nixpkgs` if we try to use it in an executable (and whether lack of failure is an intended behaviour) is an exercise for the reader.
