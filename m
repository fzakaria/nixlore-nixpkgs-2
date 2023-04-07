From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsCross.aarch64-multiplatform.mongodb`
Date: Fri, 07 Apr 2023 19:45:00 +0000
Message-ID: <225209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225209
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `env NIXPKGS_ALLOW_UNFREE=1 nix-build https://github.com/NixOS/nixpkgs/archive/0a023762fc097047c0a16fa4d2bc3ef6012f4f44.tar.gz -A pkgsCross.aarch64-multiplatform.mongodb`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/9q1rsfap6gh85aqcd62wspkycipgpx8x-mongodb-src-r6.0.5.tar.gz
source root is mongodb-src-r6.0.5
setting SOURCE_DATE_EPOCH to timestamp 1678300804 of file mongodb-src-r6.0.5/version.json
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/rdzdsg85x7m3f2dg43bm46kyf5vww1wk-mongodb-6.1.0-rc-more-specific-cache-alignment>
patching file src/mongo/db/catalog/util/partitioned.h
patching file src/mongo/db/s/resharding/resharding_metrics.cpp
Hunk #1 succeeded at 135 (offset 11 lines).
Hunk #2 succeeded at 150 (offset 11 lines).
patching file src/mongo/db/stats/counters.cpp
Hunk #1 succeeded at 45 (offset -2 lines).
Hunk #2 succeeded at 187 (offset -2 lines).
Hunk #3 succeeded at 201 (offset -2 lines).
patching file src/mongo/db/stats/counters.h
patching file src/mongo/util/aligned.h
patching file src/mongo/util/aligned_test.cpp
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/unwind/dist/config/>
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/mozjs/extract/intl/>
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/gperftools/dist/con>
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/unwind/dist/config/>
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/mozjs/extract/intl/>
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/gperftools/dist/con>
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing libtool script ./src/third_party/unwind/dist/config/ltmain.sh
fixing libtool script ./src/third_party/gperftools/dist/ltmain.sh
./src/third_party/unwind/dist/configure
./src/third_party/gperftools/dist/configure
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j16 --release --ssl --wiredtiger=on --js-engine=mozjs --use-sasl-client --disable-warnings->
SCons import failed. Unable to find engine files in:
  /nix/store/hb4d4wzvl712jikqhdh5slmvdq630kf6-scons-3.1.2/lib/scons-3.1.2
  /nix/store/syz2y6j53y5hpzbs7l0965zwxshi8iyl-python3-3.10.10/lib/scons-3.1.2
  /nix/store/syz2y6j53y5hpzbs7l0965zwxshi8iyl-python3-3.10.10/lib/scons-3.1.2
  /nix/store/hb4d4wzvl712jikqhdh5slmvdq630kf6-scons-3.1.2/lib/scons
  /nix/store/syz2y6j53y5hpzbs7l0965zwxshi8iyl-python3-3.10.10/lib/scons
  /nix/store/syz2y6j53y5hpzbs7l0965zwxshi8iyl-python3-3.10.10/lib/scons
Traceback (most recent call last):
  File "/nix/store/hb4d4wzvl712jikqhdh5slmvdq630kf6-scons-3.1.2/bin/.scons-wrapped", line 196, in <module>
    import SCons.Script
ModuleNotFoundError: No module named 'SCons'
```
### Additional context

Cross-compile

### Notify maintainers

@bluescreen303 @offline @cstrahan

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 23.05 (Stoat), 23.05.20230219.efc5989`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `""`
 - channels(nagisa): `""`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225209
