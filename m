From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spice-gtk doesn't build on master: Python module pyparsing not found
Date: Fri, 11 Feb 2022 18:52:47 +0000
Message-ID: <159315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159315
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package `spice-gtk` doesn't on master, meson fails at the check phase with `subprojects/spice-common/meson.build:140:6: ERROR: Problem encountered: Python module pyparsing not found`

### Steps To Reproduce
Building using the flake:
```console
$ git clone git@github.com:NixOS/nixpkgs.git
$ cd nixpkgs
$ nix build '.#spice-gtk'
error: builder for '/nix/store/mgs5j3b4baqjw322k7gfhx8if3wgssq3-spice-gtk-0.37.drv' failed with exit code 1;
       last 10 log lines:
       > spice-common| Run-time dependency openssl found: YES 1.1.1m
       > spice-common| Dependency celt051 skipped: feature celt051 disabled
       > spice-common| Run-time dependency opus found: YES 1.3.1
       > spice-common| Program python3 found: YES (/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python3.9)
       > spice-common| Message: Checking for python module six
       > spice-common| Message: Checking for python module pyparsing
       >
       > subprojects/spice-common/meson.build:140:6: ERROR: Problem encountered: Python module pyparsing not found
       >
       > A full log can be found at /build/spice-gtk-0.37/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/mgs5j3b4baqjw322k7gfhx8if3wgssq3-spice-gtk-0.37.drv'.
$ nix log /nix/store/mgs5j3b4baqjw322k7gfhx8if3wgssq3-spice-gtk-0.37.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/1085xrxs0sl84r12641shac53af5cr18-spice-gtk-0.37.tar.bz2
source root is spice-gtk-0.37
setting SOURCE_DATE_EPOCH to timestamp 1558007590 of file spice-gtk-0.37/doc/reference/html/spice-gtk-spice-version.html
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/54ix55g2q6jrkvgda5290azz0rbj7jix-spice-gtk-0.37/lib --libexecdir=/nix/store/54ix$
The Meson build system
Version: 0.60.3
Source dir: /build/spice-gtk-0.37
Build dir: /build/spice-gtk-0.37/build
Build type: native build
Project name: spice-gtk
Project version: 0.37
C compiler for the host machine: gcc (gcc 10.3.0 "gcc (GCC) 10.3.0")
C linker for the host machine: gcc ld.bfd 2.35.2
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program sh found: YES (/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/sh)

Executing subproject spice-common

spice-common| Project name: spice-common
spice-common| Project version: undefined
spice-common| C compiler for the host machine: gcc (gcc 10.3.0 "gcc (GCC) 10.3.0")
spice-common| C linker for the host machine: gcc ld.bfd 2.35.2
spice-common| Has header "alloca.h" : YES
spice-common| Has header "arpa/inet.h" : YES
spice-common| Has header "dlfcn.h" : YES
spice-common| Has header "inttypes.h" : YES
spice-common| Has header "malloc.h" : YES
spice-common| Has header "memory.h" : YES
spice-common| Has header "netinet/in.h" : YES
spice-common| Has header "stddef.h" : YES
spice-common| Has header "stdint.h" : YES
spice-common| Has header "stdlib.h" : YES
spice-common| Has header "strings.h" : YES
spice-common| Has header "string.h" : YES
spice-common| Has header "sys/socket.h" : YES
spice-common| Has header "sys/stat.h" : YES
spice-common| Has header "sys/types.h" : YES
spice-common| Has header "unistd.h" : YES
spice-common| Has header "regex.h" : YES
spice-common| Has header "sys/mman.h" : YES
spice-common| Checking for function "alloca" : YES
spice-common| Checking for function "sigaction" : YES
spice-common| Checking for function "drand48" : YES
spice-common| Checking for function "setlinebuf" : YES
spice-common| Checking for function "hypot" : NO
spice-common| Library m found: YES
spice-common| Checking for function "hypot" with dependency -lm: YES
spice-common| Found pkg-config: /nix/store/r255i42fsinsmjpywxzj8rsav51vx4b5-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
spice-common| Run-time dependency spice-protocol found: YES 0.14.3
spice-common| Run-time dependency glib-2.0 found: YES 2.70.2
spice-common| Run-time dependency gio-2.0 found: YES 2.70.2
spice-common| Run-time dependency gthread-2.0 found: YES 2.70.2
spice-common| Run-time dependency pixman-1 found: YES 0.38.4
spice-common| Run-time dependency openssl found: YES 1.1.1m
spice-common| Dependency celt051 skipped: feature celt051 disabled
spice-common| Run-time dependency opus found: YES 1.3.1
spice-common| Program python3 found: YES (/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python3.9)
spice-common| Message: Checking for python module six
spice-common| Message: Checking for python module pyparsing

subprojects/spice-common/meson.build:140:6: ERROR: Problem encountered: Python module pyparsing not found

A full log can be found at /build/spice-gtk-0.37/build/meson-logs/meson-log.txt
```

### Additional context
I stumbled upon this when updating and rebuilding my nixos configuration thas uses the `virtualisation.spiceUSBRedirection.enable` option.

### Notify maintainers
@xeji 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.8-zen1-1-zen, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(dettorer): `"nixgl, nixpkgs"`
 - nixpkgs: `/home/dettorer/.nix-defexpr/channels/nixpkgs`
```

### Same result on a nixos machine

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(dettorer): `"home-manager, nixos-22.05pre339888.81cef6b70fb"`
 - channels(root): `"nixos-21.11pre314557.364b5555ee0, nixpkgs-21.11pre314682.65b70fbe4c3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
$ git clone git@github.com:NixOS/nixpkgs.git
$ nix build '.#spice-gtk'
error: builder for '/nix/store/mgs5j3b4baqjw322k7gfhx8if3wgssq3-spice-gtk-0.37.drv' failed with exit code 1;
       last 10 log lines:
       > spice-common| Run-time dependency openssl found: YES 1.1.1m
       > spice-common| Dependency celt051 skipped: feature celt051 disabled
       > spice-common| Run-time dependency opus found: YES 1.3.1
       > spice-common| Program python3 found: YES (/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python3.9)
       > spice-common| Message: Checking for python module six
       > spice-common| Message: Checking for python module pyparsing
       >
       > subprojects/spice-common/meson.build:140:6: ERROR: Problem encountered: Python module pyparsing not found
       >
       > A full log can be found at /build/spice-gtk-0.37/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/mgs5j3b4baqjw322k7gfhx8if3wgssq3-spice-gtk-0.37.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159315
