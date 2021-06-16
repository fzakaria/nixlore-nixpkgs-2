From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk-16+36 fails to build
Date: Wed, 16 Jun 2021 12:28:13 +0000
Message-ID: <127083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127083
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
openjdk-16+36 fails to build, errors out with:
```
Compiling 33 files for jdk.sctp
Compiling 14 files for jdk.zipfs
during GIMPLE pass: aprefetch
/build/source/src/hotspot/share/memory/archiveBuilder.cpp: In constructor 'ArchiveBuilder::ArchiveBuilder(DumpRegion*, DumpRegion*, DumpRegion*)':
/build/source/src/hotspot/share/memory/archiveBuilder.cpp:161:1: internal compiler error: in gimple_build_call, at gimple.c:264
  161 | ArchiveBuilder::ArchiveBuilder(DumpRegion* mc_region, DumpRegion* rw_region, DumpRegion* ro_region)
      | ^~~~~~~~~~~~~~
Please submit a full bug report,
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.
make[3]: *** [lib/CompileJvm.gmk:143: /build/source/build/linux-x86_64-server-release/hotspot/variant-server/libjvm/objs/archiveBuilder.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [make/Main.gmk:252: hotspot-server-libs] Error 2
make[2]: *** Waiting for unfinished jobs....

ERROR: Build failed for target 'all' in configuration 'linux-x86_64-server-release' (exit code 2) 
Stopping sjavac server

=== Output from failing command(s) repeated here ===
* For target hotspot_variant-server_libjvm_objs_archiveBuilder.o:
during GIMPLE pass: aprefetch
/build/source/src/hotspot/share/memory/archiveBuilder.cpp: In constructor 'ArchiveBuilder::ArchiveBuilder(DumpRegion*, DumpRegion*, DumpRegion*)':
/build/source/src/hotspot/share/memory/archiveBuilder.cpp:161:1: internal compiler error: in gimple_build_call, at gimple.c:264
  161 | ArchiveBuilder::ArchiveBuilder(DumpRegion* mc_region, DumpRegion* rw_region, DumpRegion* ro_region)
      | ^~~~~~~~~~~~~~
Please submit a full bug report,
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.

* All command lines available in /build/source/build/linux-x86_64-server-release/make-support/failure-logs.
=== End of repeated output ===

No indication of failed target found.
Hint: Try searching the build log for '] Error'.
Hint: See doc/building.html#troubleshooting for assistance.

make[1]: *** [/build/source/make/Init.gmk:315: main] Error 2
make: *** [/build/source/make/Init.gmk:186: all] Error 2
```
**To Reproduce**
Steps to reproduce the behavior:
1. checkout nixpkgs rev `73e98d5c40ff242df12069735378fa3ee0af82d1`
2. try to build openjdk (attribute `jdk`)

**Expected behavior**
build should succeed, like `openjdk-8u272-b10` (which does succeed).

**Additional context**

**Notify maintainers**
@edwtjo

**Metadata**
system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.4pre20210604_8e6ee1b, channels(zseri): "nixpkgs-21.11pre294296.12e7af1cfb3", nixpkgs: /home/zseri/.nix-defexpr/channels/nixpkgs

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - jdk
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127083
