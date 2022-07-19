From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Tue, 19 Jul 2022 23:09:07 +0000
Message-ID: <181943.rc925027662@nixpkgs.nixlore.dev>
In-Reply-To: <181943.rc924176792@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.rc924176792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r925027662
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -114,6 +114,14 @@ let
>      ++ lib.optional (!(crossMingw && crossStageStatic))
>        "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
>  
> +    # cross-built gcc needs to be tricked as if it is built with headers

## A bit of generic background before we dive into mips64el details

Fundamentally stack protector slightly modifies original C code with an equivalent like:
```c
void func() { <code>; }
```
to something like:
```c
void func() {
    long canary = __stack_chk_guard();
    <code>;
    if (canary != __stack_chk_guard()) __stack_check_fail().
}
```
The compiler can either generate special code in place of __underscodres or use it as is.

The trick is where to pick a canary. Ideally it should be a random per-thread value. For example on x86_64 kernel provides that as a fixed offset of TLS page: `__stack_chk_guard == %gs:0x14`, `powerc64le` does `-0x7008(2)` (`r2` is a TOC pointer, not sure who points value there). The takeaway here is that reading a value might not require any symbol relocations: it's a somewhat simple memory read.

The fallback code has no these nice properties: it uses global variable (which everyone could read or modify, main security concern) and possibly calls external function:
```c
extern void *__stack_chk_guard; /* from libssp? */
void func() {
    long canary = __stack_chk_guard;
    <code>;
    if (canary != __stack_chk_guard) __stack_check_fail().
}
```
This means that the ABI assumptions of code compiled by different backend implementations of the same target platform are slightly different:
- global variable `__stack_chk_guard` either has to exist or not
- global function `__stack_check_fail()` either has to exist of not (sometimes targets use module-local call to avoid registrer pressure and PLT on this slow path, i386 and ppc32 does it and has some troubles on musl: https://gcc.gnu.org/legacy-ml/gcc/2020-01/msg00454.html)

Mixing code from both usually causes complains about missing symbols that one backend generates as external symbols (and assumes `libssp` to be used) and another implements as builtins (and avoids `libssp`).

Most of the time throwing `llssp` in (or the equivalent) feels like it works. But it's more of a workaround.

## Let's check what mips64el does in both cases

Could it be that `mips` has no target specific code at all and always falls back to generic `libssp` code?

Building two compilers: cross-compiler (usually works), cross-build (expected to be problematic):
```
$ nix-build -A pkgsCross.mips64el-linux-gnuabin32.stdenv.cc -A pkgsCross.mips64el-linux-gnuabin32.gcc
```
Checking both:

cross-compiler (usually works):
```
$ printf "int main(){}" | ./result/bin/mips64el-unknown-linux-gnuabin32-gcc -S -x c - -o - -fstack-protector-all | fgrep stack
        lw      $2,%got_disp(__stack_chk_guard)($28)
        lw      $2,%got_disp(__stack_chk_guard)($28)
        lw      $2,%call16(__stack_chk_fail)($28)
        .reloc  1f,R_MIPS_JALR,__stack_chk_fail
        .section        .note.GNU-stack,"",@progbits
```
It reads `__stack_chk_guard` global as is and calls `__stack_chk_fail` as is.

cross-built compiler:
```
        lw      $2,%got_disp(__stack_chk_guard)($28)
        lw      $2,%got_disp(__stack_chk_guard)($28)
        lw      $2,%call16(__stack_chk_fail)($28)
        .reloc  1f,R_MIPS_JALR,__stack_chk_fail
```
Both look almost identical. That means mips does not have any special stack protector code (TIL).

[ I don't like that missing gnustack. I suspect I broke header detection again. Will double-check tomorrow. ]
