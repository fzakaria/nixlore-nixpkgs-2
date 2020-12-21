From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 21 Dec 2020 19:11:17 +0000
Message-ID: <105439.c749146356@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-749146356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105439` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- bazel-watcher
- python37Packages.arviz
- python37Packages.graph_nets
- python37Packages.mask-rcnn
- python37Packages.pymc3
- python37Packages.tensorflow-probability
- python38Packages.mask-rcnn
- tts

  5 packages failed to build:

- bazel (bazel_3)
- bazel-remote
- python37Packages.tensorflow_2 (python37Packages.tensorflow-build_2)
- python38Packages.tensorflow_2 (python38Packages.tensorflow-build_2)
- python39Packages.tensorflow_2 (python39Packages.tensorflow-build_2)

bazel
```
Execution platform: //:default_host_platform
0  0x1024bda51  __assert_rtn + 129
1  0x102696444  ld::passes::stubs::x86_64::classic::LazyPointerAtom::LazyPointerAtom(ld::passes::stubs::Pass&, ld::Atom const&, bool, bool) + 420
2  0x102693c6a  ld::passes::stubs::Pass::makeStub(ld::Atom const&, bool) + 2762
3  0x102694c5f  ld::passes::stubs::Pass::process(ld::Internal&) + 2511
4  0x1026952c0  ld::passes::stubs::doPass(Options const&, ld::Internal&) + 128
5  0x1024beff4  main + 1860
A linker snapshot was created at:
        /tmp/zipper-2020-11-21-190013.ld-snapshot
ld: Assertion failed: (targetAtom != NULL), function Fixup, file ../../../../ld64/src/ld/ld.hpp, line 776.
clang-6.0: error: linker command failed with exit code 1 (use -v to see invocation)
Target //src:bazel_nojdk failed to build
INFO: Elapsed time: 207.526s, Critical Path: 24.92s
INFO: 552 processes: 95 internal, 457 local.
FAILED: Build did NOT complete successfully

ERROR: Could not build Bazel
```
