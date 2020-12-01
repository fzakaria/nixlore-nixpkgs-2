From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bintools-wrapper change causes builds to fail on darwin - ld: Assertion failed
Date: Tue, 01 Dec 2020 10:55:35 +0000
Message-ID: <105573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105573
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR;

The builds error out with:
```
ld: Assertion failed: (targetAtom != NULL), function Fixup, file ../../../../ld64/src/ld/ld.hpp, line 776.
```
Currently effected packages are:

* ~libmodplug~ (fixed with https://github.com/NixOS/nixpkgs/pull/106430)
* ~bazel~ (2021-02-02: fixed by using clang 7 to build, and removing the `-mmacosx-version-min` flag -- see https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770754166)
* bazel-watcher (see https://github.com/NixOS/nixpkgs/pull/105669#issuecomment-737409933)

@uri-canva bisected this commit 473b341fb to be responsible for the error, and verified that reverting that change makes them build again.

----

Seems like libmodplug broke in eval [1628634](https://hydra.nixos.org/eval/1628634?filter=libmodplug&compare=1628631&full=#tabs-now-fail), when the changes for big sur where merged: #98541 ([changes](https://hydra.nixos.org/api/scmdiff?uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev2=4dc0a9a0a7f17a08e8a45195a02ebe24b0d91161&branch=&rev1=65c4e2500f25076a2db330b8953410faab817420&type=git))

Could this be a reason for those linker errors?

_Originally posted by @avdv in https://github.com/NixOS/nixpkgs/issues/105439#issuecomment-735858154_

For posterity:
```
load_pat.lo modplug.lo -lm 
libtool: link: clang++ -dynamiclib -Wl,-undefined -Wl,dynamic_lookup -o .libs/libmodplug.1.dylib  .libs/sndmix.o .libs/sndfile.o .libs/snd_fx.o .libs/snd_flt.o .libs/snd_dsp.o .libs/fastmix.o .libs/mmcmp.o .libs/load_xm.o .libs/load_wav.o .libs/load_umx.o .libs/load_ult.o .libs/load_stm.o .libs/load_s3m.o .libs/load_ptm.o .libs/load_okt.o .libs/load_mtm.o .libs/load_mod.o .libs/load_med.o .libs/load_mdl.o .libs/load_it.o .libs/load_far.o .libs/load_dsm.o .libs/load_dmf.o .libs/load_dbm.o .libs/load_ams.o .libs/load_amf.o .libs/load_669.o .libs/load_j2b.o .libs/load_mt2.o .libs/load_psm.o .libs/load_abc.o .libs/load_mid.o .libs/load_pat.o .libs/modplug.o   -lm  -g -O2 -mmacosx-version-min=10.5 -mmacosx-version-min=10.5   -install_name  /nix/store/v8hkzrplvwcikdidk761a04by98wjs3j-libmodplug-0.8.9.0/lib/libmodplug.1.dylib -compatibility_version 2 -current_version 2.0 -Wl,-single_module
0  0x10ff56a51  __assert_rtn + 129
1  0x11012f444  ld::passes::stubs::x86_64::classic::LazyPointerAtom::LazyPointerAtom(ld::passes::stubs::Pass&, ld::Atom const&, bool, bool) + 420
2  0x11012cc6a  ld::passes::stubs::Pass::makeStub(ld::Atom const&, bool) + 2762
3  0x11012dc5f  ld::passes::stubs::Pass::process(ld::Internal&) + 2511
4  0x11012e2c0  ld::passes::stubs::doPass(Options const&, ld::Internal&) + 128
5  0x10ff57ff4  main + 1860
A linker snapshot was created at:
        /tmp/libmodplug.1.dylib-2020-10-22-030016.ld-snapshot
ld: Assertion failed: (targetAtom != NULL), function Fixup, file ../../../../ld64/src/ld/ld.hpp, line 776.
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:492: libmodplug.la] Error 1
```
Seems to happen with clang 6 and clang 7.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105573
