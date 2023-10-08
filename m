From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evince 44.3 does not cross-compile build x86_64 host aarch64-multi
Date: Sun, 08 Oct 2023 12:50:13 +0000
Message-ID: <259759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259759
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hello,

evince 44.3 fails on staging-next to cross compile on build x86_64 host aarch64-multiplatform.
gi-docgen and pkg-config are in the nativeBuildInputs though still produces an error.

any ideas?
thnx.

```
$ nix log /nix/store/gca70wlj60fka69vazh736rddv79n00s-evince-aarch64-unknown-linux-gnu-44.3.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/gca70wlj60fka69vazh736rddv79n00s-evince-aarch64-unknown-linux-gnu-44.3.drv^*'
unpacking sources
unpacking source archive /nix/store/3zr40j6kibhhgz485xg3apfjbqsp9yf9-evince-44.3.tar.xz
source root is evince-44.3
setting SOURCE_DATE_EPOCH to timestamp 1688229035 of file evince-44.3/thumbnailer/meson.build
patching sources
updateAutotoolsGnuConfigScriptsPhase
updateAutotoolsGnuConfigScriptsPhase
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/wyqjqv9bpl2fhdzhi1c8nz1i2mf4i8nv-evince-aarch64-unknown-linux-gnu-44.3/lib --libexecdir=/nix/store/wyqjqv9bpl2fhdzhi1c8nz1i2mf4i8nv-evince-aarch64-unknown-linux-gnu-44.3/libexec>
The Meson build system
Version: 1.2.1
Source dir: /build/evince-44.3
Build dir: /build/evince-44.3/build
Build type: cross build
Project name: evince
Project version: 44.3
C compiler for the host machine: aarch64-unknown-linux-gnu-gcc (gcc 12.3.0 "aarch64-unknown-linux-gnu-gcc (GCC) 12.3.0")
C linker for the host machine: aarch64-unknown-linux-gnu-gcc ld.bfd 2.40
Compiler for language c for the build machine not found.
Build machine cpu family: x86_64
Build machine cpu: x86_64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
Checking if "Support for nl_langinfo" compiles: YES 
Compiler for C supports arguments -Wno-deprecated-declarations: YES 
Found pkg-config: /nix/store/czxqhnrw95q8pj3r2783kyv39jbs24yj-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/aarch64-unknown-linux-gnu-pkg-config (0.29.2)
Run-time dependency gdk-pixbuf-2.0 found: YES 2.42.10
Run-time dependency gio-2.0 found: YES 2.76.4
Run-time dependency glib-2.0 found: YES 2.76.4
Run-time dependency gmodule-2.0 found: YES 2.76.4
Run-time dependency gmodule-no-export-2.0 found: YES 2.76.4
Run-time dependency gtk+-3.0 found: YES 3.24.38
Run-time dependency gthread-2.0 found: YES 2.76.4
Run-time dependency libhandy-1 found: YES 1.8.2
Library m found: YES
Did not find pkg-config by name 'pkg-config'
Found Pkg-config: NO
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency gi-docgen found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency gi-docgen

meson.build:170:15: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/evince-44.3/build/meson-logs/meson-log.txt
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259759
