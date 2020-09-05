From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross-compiling for Windows on Darwin fails at mcfgthreads
Date: Sat, 05 Sep 2020 11:23:59 +0000
Message-ID: <97214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97214
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to build a Windows cross-compiler on Darwin fails at the build of mcfgthreads.

**To Reproduce**
On a Darwin host, macOS 10.15.6 (19G2021) in my case:
```
nix-shell -p '(import <nixpkgs> { crossSystem = { config = "x86_64-w64-mingw32"; libc = "msvcrt"; }; }).hello'
```
**Expected behavior**
The `hello` package should be built using a Windows cross-compiler.

**Additional context**
Compiling fails at the `mcfgthreads` package. The `configure` phase runs through, but `make` fails:
```
building
build flags: SHELL=/nix/store/v2s6gfd99q8hl2l1ysc56158ry1csjas-bash-4.4-p23/bin/bash
Makefile:1490: warning: ignoring prerequisites on suffix rule definition
  GEN      .pch.h
  CC       .pch.h.gch
make  all-am
make[1]: Entering directory '/nix/var/tmp/nix-build-mcfgthreads-git-x86_64-w64-mingw32.drv-0/source'
Makefile:1490: warning: ignoring prerequisites on suffix rule definition
  CC       src/mcfgthread_12_dll-dll_startup.o
cc1: error: ./.pch.h.gch: had text segment at different address [-Werror]
cc1: all warnings being treated as errors
```
This overlay fixes the problem for me:
```
(self: super: {
    windows = super.windows // {
        mcfgthreads = super.windows.mcfgthreads.overrideAttrs (attrs: {
            prePatch = "sed -i 's/-Werror//' Makefile.am";
        });
    };
})
```
You can reproduce a successful build like this:
```
nix-shell -p '(import <nixpkgs> { overlays = [ (self: super: { windows = super.windows // { mcfgthreads = super.windows.mcfgthreads.overrideAttrs (attrs: { prePatch = "sed -i \'s/-Werror//\' Makefile.am"; }); }; }) ]; crossSystem = { config = "x86_64-w64-mingw32"; libc = "msvcrt"; }; }).hello'
```
However, I am uncertain, whether this is the proper fix or whether I should dig deeper to diagnose the root cause of this `had text segment at different address` diagnostic.

**Notify maintainers**
@Ericson2314 (not listed as maintainer, but introduced `mcfgthreads` and might know how to fix)

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(Michael): `"nixpkgs-20.09pre241485.4aa5466cbc7"`
 - nixpkgs: `/Users/Michael/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97214
