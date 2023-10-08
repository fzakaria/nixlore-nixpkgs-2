From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-color-manager 3.32.0 fails to cross compile on build x86_64 host aarch64-multi
Date: Sun, 08 Oct 2023 12:53:08 +0000
Message-ID: <259760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259760
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hello,

gnome-color-manager fails to cross-compile on build x86_64 host aarch64-multiplatform.
it complains about not detecting the glib version and fails with the lack of glib-compile-resources.


any ideas?
thnx.

```
$ nix log /nix/store/1f8yv1sgl5yy3c5b0p2i80v6h3y1k1wm-gnome-color-manager-aarch64-unknown-linux-gnu-3.32.0.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/1f8yv1sgl5yy3c5b0p2i80v6h3y1k1wm-gnome-color-manager-aarch64-unknown-linux-gnu-3.32.0.drv^*'
unpacking sources
unpacking source archive /nix/store/0ql9ly1d6fmam2mm636n0px24y96yvr5-gnome-color-manager-3.32.0.tar.xz
source root is gnome-color-manager-3.32.0
setting SOURCE_DATE_EPOCH to timestamp 1552046787 of file gnome-color-manager-3.32.0/src/meson.build
patching sources
applying patch /nix/store/j96i1x06h2nlqz1v4mldsnl9h77nx04p-0001-Fix-build-with-Exiv2-0.28.patch
patching file src/gcm-helper-exiv.cpp
updateAutotoolsGnuConfigScriptsPhase
updateAutotoolsGnuConfigScriptsPhase
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/d295z4ki7id9dki8lqa1pgmrabb7m8pm-gnome-color-manager-aarch64-unknown-linux-gnu-3.32.0/lib --libexecdir=/nix/store/d295z4ki7id9dki8lqa1pgmrabb7m8pm-gnome-color-manager-aarch64-un>
The Meson build system
Version: 1.2.1
Source dir: /build/gnome-color-manager-3.32.0
Build dir: /build/gnome-color-manager-3.32.0/build
Build type: cross build
Project name: gnome-color-manager
Project version: 3.32.0
C compiler for the host machine: aarch64-unknown-linux-gnu-gcc (gcc 12.3.0 "aarch64-unknown-linux-gnu-gcc (GCC) 12.3.0")
C linker for the host machine: aarch64-unknown-linux-gnu-gcc ld.bfd 2.40
C++ compiler for the host machine: aarch64-unknown-linux-gnu-g++ (gcc 12.3.0 "aarch64-unknown-linux-gnu-g++ (GCC) 12.3.0")
C++ linker for the host machine: aarch64-unknown-linux-gnu-g++ ld.bfd 2.40
Compiler for language c for the build machine not found.
Compiler for language cpp for the build machine not found.
Build machine cpu family: x86_64
Build machine cpu: x86_64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
Compiler for C supports arguments -fstack-protector-strong: YES 
Compiler for C supports arguments -Waggregate-return: YES 
Compiler for C supports arguments -Warray-bounds: YES 
Compiler for C supports arguments -Wcast-align: YES 
Compiler for C supports arguments -Wclobbered: YES 
Compiler for C supports arguments -Wdeclaration-after-statement: YES 
Compiler for C supports arguments -Wempty-body: YES 
Compiler for C supports arguments -Wextra: YES 
meson.build:62: WARNING: Consider using the built-in warning_level option instead of using "-Wextra".
Compiler for C supports arguments -Wformat=2: YES 
Compiler for C supports arguments -Wformat-nonliteral: YES 
Compiler for C supports arguments -Wformat-security: YES 
Compiler for C supports arguments -Wformat-signedness: YES 
Compiler for C supports arguments -Wignored-qualifiers: YES 
Compiler for C supports arguments -Wimplicit-function-declaration: YES 
Compiler for C supports arguments -Winit-self: YES 
Compiler for C supports arguments -Winline: YES 
Compiler for C supports arguments -Wmissing-declarations: YES 
Compiler for C supports arguments -Wmissing-format-attribute: YES 
Compiler for C supports arguments -Wmissing-include-dirs: YES 
Compiler for C supports arguments -Wmissing-noreturn: YES 
Compiler for C supports arguments -Wmissing-parameter-type: YES 
Compiler for C supports arguments -Wmissing-prototypes: YES 
Compiler for C supports arguments -Wnested-externs: YES 
Compiler for C supports arguments -Wno-discarded-qualifiers: YES 
Compiler for C supports arguments -Wno-missing-field-initializers: YES 
Compiler for C supports arguments -Wno-strict-aliasing: YES 
Compiler for C supports arguments -Wno-suggest-attribute=format: YES 
Compiler for C supports arguments -Wno-unused-parameter: YES 
Compiler for C supports arguments -Wold-style-definition: YES 
Compiler for C supports arguments -Woverride-init: YES 
Compiler for C supports arguments -Wpacked: YES 
Compiler for C supports arguments -Wpointer-arith: YES 
Compiler for C supports arguments -Wredundant-decls: YES 
Compiler for C supports arguments -Wreturn-type: YES 
Compiler for C supports arguments -Wshadow: YES 
Compiler for C supports arguments -Wsign-compare: YES 
Compiler for C supports arguments -Wstrict-aliasing: YES 
Compiler for C supports arguments -Wstrict-prototypes: YES 
Compiler for C supports arguments -Wswitch-default: YES 
Compiler for C supports arguments -Wtype-limits: YES 
Compiler for C supports arguments -Wundef: YES 
Compiler for C supports arguments -Wuninitialized: YES 
Compiler for C supports arguments -Wunused-but-set-variable: YES 
Compiler for C supports arguments -Wwrite-strings: YES 
Compiler for C supports link arguments -Wl,-z,relro: YES 
Compiler for C supports link arguments -Wl,-z,now: YES 
Found pkg-config: /nix/store/czxqhnrw95q8pj3r2783kyv39jbs24yj-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/aarch64-unknown-linux-gnu-pkg-config (0.29.2)
Run-time dependency gio-2.0 found: YES 2.76.4
Run-time dependency gtk+-3.0 found: YES 3.24.38
Run-time dependency libexif found: YES 0.6.24
Run-time dependency libtiff-4 found: YES 4.5.1
Run-time dependency colord found: YES 1.4.6
Run-time dependency colord-gtk found: YES 0.3.0
Run-time dependency libcanberra-gtk3 found: YES 0.30
WARNING: find_library('libm') starting in "lib" only works by accident and is not portable
Library libm found: YES
Run-time dependency lcms2 found: YES 2.15
Run-time dependency vte-2.91 found: YES 0.72.2
Run-time dependency exiv2 found: YES 0.27.7
Dependency exiv2 found: YES 0.27.7 (cached)
Configuring config.h using configuration
Program msgfmt found: YES (/nix/store/3z2vq1zm9kjjw9v7byx52bj6jx3sv59n-gettext-0.21.1/bin/msgfmt)
Program itstool found: YES (/nix/store/abqz6zhjgcy7d5idyjcij7rs3r74bp9w-itstool-2.0.7/bin/itstool)
Program msgmerge found: YES (/nix/store/3z2vq1zm9kjjw9v7byx52bj6jx3sv59n-gettext-0.21.1/bin/msgmerge)
Program msgfmt found: YES (/nix/store/3z2vq1zm9kjjw9v7byx52bj6jx3sv59n-gettext-0.21.1/bin/msgfmt)
Program docbook2man found: NO
Program msginit found: YES (/nix/store/3z2vq1zm9kjjw9v7byx52bj6jx3sv59n-gettext-0.21.1/bin/msginit)
Program msgmerge found: YES (/nix/store/3z2vq1zm9kjjw9v7byx52bj6jx3sv59n-gettext-0.21.1/bin/msgmerge)
Program xgettext found: YES (/nix/store/3z2vq1zm9kjjw9v7byx52bj6jx3sv59n-gettext-0.21.1/bin/xgettext)
Did not find pkg-config by name 'pkg-config'
Found Pkg-config: NO
WARNING: Could not detect glib version, assuming 2.54. You may get build errors if your glib is older.
Program glib-compile-resources found: NO

src/meson.build:3:29: ERROR: Program 'glib-compile-resources' not found or not executable

A full log can be found at /build/gnome-color-manager-3.32.0/build/meson-logs/meson-log.txt
```
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259760
