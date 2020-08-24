From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: install_name_tool fails rewriting install names/rpath of libcache.dylib on macOS
Date: Mon, 24 Aug 2020 09:25:52 +0000
Message-ID: <96155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96155
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**I hit enter by accident, still typing this up — sorry :/**

**Describe the bug**
I am trying to build KiCad on macOS. To this end I made already the dependencies tcl/tk and libngspice compile on macOS/Darwin. KiCad compiles fine for me locally, however it fails during the install phase:
```
error: /nix/store/4jhsnmp85b2y30cwyg3xzyffdzzbqasz-cctools-binutils-darwin-927.0.2/bin/install_name_tool: changing install names or rpaths can't be redone for: /nix/store/d853iifddn0y5lapckm5l8mlnwsgp5aw-kicad-base-5.1.6/eeschema.app/Contents/Frameworks/libcache.dylib (for architecture i386) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
CMake Error at /nix/store/86n8a7g44r7wxqjsi4i72r33c5s22i8j-cmake-3.18.0/share/cmake-3.18/Modules/BundleUtilities.cmake:901 (message):
  Command failed:

   '/nix/store/4jhsnmp85b2y30cwyg3xzyffdzzbqasz-cctools-binutils-darwin-927.0.2/bin/install_name_tool' '-change' '/usr/lib/system/libcompiler_rt.dylib' '@executable_path/../Frameworks/libcompiler_rt.dylib' '-change' '/usr/lib/system/libdispatch.dylib' '@executable_path/../Frameworks/libdispatch.dylib' '-change' '/usr/lib/system/libdyld.dylib' '@executable_path/../Frameworks/libdyld.dylib' '-change' '/usr/lib/system/libsystem_blocks.dylib' '@executable_path/../Frameworks/libsystem_blocks.dylib' '-change' '/usr/lib/system/libsystem_c.dylib' '@executable_path/../Frameworks/libsystem_c.dylib' '-change' '/usr/lib/system/libsystem_kernel.dylib' '@executable_path/../Frameworks/libsystem_kernel.dylib' '-change' '/usr/lib/system/libsystem_malloc.dylib' '@executable_path/../Frameworks/libsystem_malloc.dylib' '-change' '/usr/lib/system/libsystem_platform.dylib' '@executable_path/../Frameworks/libsystem_platform.dylib' '-change' '/usr/lib/system/libsystem_pthread.dylib' '@executable_path/../Frameworks/libsystem_pthread.dylib' '-id' '@executable_path/../Frameworks/libcache.dylib' '/nix/store/d853iifddn0y5lapckm5l8mlnwsgp5aw-kicad-base-5.1.6/eeschema.app/Contents/Frameworks/libcache.dylib'
Call Stack (most recent call first):
  /nix/store/86n8a7g44r7wxqjsi4i72r33c5s22i8j-cmake-3.18.0/share/cmake-3.18/Modules/BundleUtilities.cmake:975 (fixup_bundle_item)
  eeschema/cmake_install.cmake:78 (fixup_bundle)
  cmake_install.cmake:62 (include)


make: *** [Makefile:138: install] Error 1
```
Obviously I can't re-compile and/or re-link libcache.dylib, as it is a system library. I'm not sure what to do here. As far as I can tell, I don't even need the i386-stuff.

To compile KiCad I used the already-patched repo of wxwidgets maintained by KiCad and a default.nix to override the default wxGTK in KiCad contained in the following gist:

https://gist.github.com/hannesweisbach/e1a9203e3bc2a00f482309cc5a1bfc73

kicad/base.nix still contains some modifications (because I couldn't figure out how to overlay a "nested" callpackages: base inside kicad):

*     ++ [ (if ngspiceSupport then "-DKICAD_SPICE=ON" else "-DKICAD_SPICE=OFF") ]
*   nativeBuildInputs = [ cmake doxygen pkgconfig lndir file which ];

Compiling KiCad from source, with the dependencies from Nix, i.e. only KiCad itself outside of Nix, compiles and runs fine:
```
CMAKE_PREFIX_PATH=/nix/store/cwp8bxkigri244ab6bjnw66hi8k8knhr-wxwidgets-kicad-kicad/:/nix/store/qmf2xw5p6wmy47iaq3lff6dh45hnlvfl-glm-0.9.8.5/include cmake .. -DKICAD_SPICE=OFF -DKICAD_USE_OCE=OFF -DKICAD_USE_OCC=ON -DOCC_INCLUDE_DIR=/nix/store/rnm43hk5l640grcgrg2sqa87m40llpyj-opencascade-occt-7.3.0p3/include/opencascade -DOCC_LIBRARY_DIR=/nix/store/rnm43hk5l640grcgrg2sqa87m40llpyj-opencascade-occt-7.3.0p3/lib/ -DKICAD_SCRIPTING=OFF
```
**To Reproduce**
Steps to reproduce the behavior:
1. Download kicad-wxwidgets.nix and default.nix
2. Execute nix-shell
3. Build should succeed, but install phase failes.

**Expected behavior**
KiCad should install fine.

**Screenshots**

Full backlog available here:
https://gist.github.com/hannesweisbach/3c3b20123275f450ef92bc7235c8bf37

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
I don't think this does apply here, still adding maintainers, for completeness:

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(hannesweisbach): `""`
 - channels(root): `"nixpkgs-20.09pre239930.b4aa1309779"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
***Edit: this might be a bug in KiCad; still investigating***

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96155
