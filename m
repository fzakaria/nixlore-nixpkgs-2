From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc: error: Ada compiler not installed on this system
Date: Tue, 26 Oct 2021 10:55:22 +0000
Message-ID: <142943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142943
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coreboot cannot find ada compiler (gnat)

this could be a bug in

* gnat, langAda = true, [pkgs/development/compilers/gcc/10/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/gcc/10/default.nix)
* gnatboot, pname = "gentoo-gnatboot", [pkgs/development/compilers/gnatboot/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/gnatboot/default.nix)
* my steps to build coreboot

part of #62314

short version:
```sh
nix-shell -p clang gnat10 gnatboot
echo "procedure conftest is begin null; end conftest;" >conftest.adb
gcc -c conftest.adb
# gcc: error: conftest.adb: Ada compiler not installed on this system
```
long version:

based on https://nixos.wiki/wiki/Coreboot
```sh
git clone https://review.coreboot.org/coreboot.git --depth 1
cd coreboot
git submodule update --init --checkout --depth 1

nix-shell -p ncurses bison flex clang gnat10 gnatboot zlib acpica-tools pkgconfig

# select mainboard ...
NIX_LDFLAGS="$NIX_LDFLAGS -lncurses" make menuconfig
```
```
make crossgcc
Welcome to the coreboot cross toolchain builder v2021-10-26_83f71f6c 
Target architecture is i386-elf
Found compatible Ada compiler, enabling Ada support by default.
[...]
Building GCC v11.2.0 for target ... failed. Check 'build-i386-elf-GCC/build.log'.
```
```
grep -i -e gnat -e ada util/crossgcc/build-i386-elf-GCC/build.log
checking for gnatbind... gnatbind             # GNATBIND == gnatbind
checking for gnatmake... gnatmake            # GNATMAKE == gnatmake
checking whether compiler driver understands Ada... no         # acx_cv_cc_gcc_supports_ada == no
configure: error: GNAT is required to build ada
```
all 3 are required
```sh
# util/crossgcc/gcc-11.2.0/configure

if test "x$GNATBIND" != xno && test "x$GNATMAKE" != xno && test x$acx_cv_cc_gcc_supports_ada != xno; then
  have_gnat=yes
else
  have_gnat=no
fi
```
test for `acx_cv_cc_gcc_supports_ada`
```sh
nano +5420 util/crossgcc/gcc-11.2.0/configure
# ...
cat >conftest.adb <<EOF
procedure conftest is begin null; end conftest;
EOF
# ...
${CC} -c conftest.adb
```
where `${CC} -c conftest.adb` evaluates to `gcc -c conftest.adb`, so the test is
```sh
nix-shell -p clang gnat10 gnatboot

cat >conftest.adb <<EOF
procedure conftest is begin null; end conftest;
EOF

gcc -c conftest.adb
# gcc: error: conftest.adb: Ada compiler not installed on this system
```
this tries to open `nix-support/gnat-cflags`, but no such file
```
strace gcc -c conftest.adb 2>&1 | grep -i -e gnat -e ada 
newfstatat(AT_FDCWD, "/nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/nix-support/gnat-cflags", 0x7ffe9a14bc90, 0) = -1 ENOENT (No such file or directory)
write(2, "gcc: error: conftest.adb: Ada co"..., 68gcc: error: conftest.adb: Ada compiler not installed on this system
```
`gnatmake` works by setting `adainclude` and `adalib`
```
gnatmake conftest.adb 
/nix/store/likham1xha4s3df3v9azdrwpk481bgpf-gentoo-gnatboot-wrapper-4.1/bin/gnatbind -aO./ -I/nix/store/fyh2mqdfijrxjswiy0yfgpi6hpafwnyf-gentoo-gnatboot-4.1/lib/gnatgcc/x86_64-pc-linux-gnu/4.1/adainclude -I/nix/store/fyh2mqdfijrxjswiy0yfgpi6hpafwnyf-gentoo-gnatboot-4.1/lib/gnatgcc/x86_64-pc-linux-gnu/4.1/adalib -I- -x conftest.ali
/nix/store/likham1xha4s3df3v9azdrwpk481bgpf-gentoo-gnatboot-wrapper-4.1/bin/gnatlink conftest.ali

./conftest && echo ok
ok
```
### related

https://gcc.gnu.org/wiki/DebuggingGCC#Debugging_the_Ada_Compiler

[in theory](https://stackoverflow.com/questions/11536284/ada-compiler-not-installed-on-this-system-error-after-make-in-fedora-16), `gcc -c conftest.adb` should call `gnat1` behind the scenes
```
gnat1 compile conftest.adb
fatal error, run-time library not installed correctly
cannot locate file system.ads
compilation abandoned
```
```
find /nix/store/*-gnat* -name system.ads
/nix/store/akx8p18arwaslrkpx2zcqmsvf45d6sim-gnat-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/adainclude/system.ads
/nix/store/fyh2mqdfijrxjswiy0yfgpi6hpafwnyf-gentoo-gnatboot-4.1/lib/gnatgcc/x86_64-pc-linux-gnu/4.1/adainclude/system.ads
/nix/store/g07dwch8fxf5v187dgjmy7j85sdql4ap-gnat-10.3.0/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/adainclude/system.ads
```
i guess the `gnat1` executable should be wrapped, so the `adainclude` path is found

`gnat1` is only provided by the `gnatboot` package (why not by all the other gnat packages?)

cc @Lucus16 @petabyteboy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142943
