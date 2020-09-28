From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.90.0 -> 2.90.1
Date: Mon, 28 Sep 2020 15:20:46 +0000
Message-ID: <98982.c700075638@nixpkgs.nixlore.dev>
In-Reply-To: <98982@nixpkgs.nixlore.dev>
References: <98982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98982#issuecomment-700075638
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build OK on `linux x64`. FAILED on `darwin x64`:

```
$ nix-build -A blender
[..]
/private/var/folders/hk/77b9kbln51v8hgc1c6j767k00000gn/T/nix-build-embree-3.11.0.drv-0/source/common/algorithms/../math/math.h:204:22: note: 'sincosf' declared here
  __forceinline void sincosf(float x, float *sin, float *cos) {
                     ^
1 error generated.
1 error generated.
make[2]: *** [common/algorithms/CMakeFiles/algorithms.dir/build.make:121: common/algorithms/CMakeFiles/algorithms.dir/parallel_for_for.cpp.o] Error 1
make[2]: *** [common/algorithms/CMakeFiles/algorithms.dir/build.make:108: common/algorithms/CMakeFiles/algorithms.dir/parallel_prefix_sum.cpp.o] Error 1
In file included from /private/var/folders/hk/77b9kbln51v8hgc1c6j767k00000gn/T/nix-build-embree-3.11.0.drv-0/source/common/algorithms/parallel_partition.cpp:4:
In file included from /private/var/folders/hk/77b9kbln51v8hgc1c6j767k00000gn/T/nix-build-embree-3.11.0.drv-0/source/common/algorithms/parallel_partition.h:6:
In file included from /private/var/folders/hk/77b9kbln51v8hgc1c6j767k00000gn/T/nix-build-embree-3.11.0.drv-0/source/common/algorithms/parallel_for.h:8:
/private/var/folders/hk/77b9kbln51v8hgc1c6j767k00000gn/T/nix-build-embree-3.11.0.drv-0/source/common/algorithms/../math/math.h:205:5: error: use of undeclared identifier '__sincosf'; did you mean 'sincosf'?
    __sincosf(x,sin,cos);
    ^~~~~~~~~
    sincosf
/private/var/folders/hk/77b9kbln51v8hgc1c6j767k00000gn/T/nix-build-embree-3.11.0.drv-0/source/common/algorithms/../math/math.h:204:22: note: 'sincosf' declared here
  __forceinline void sincosf(float x, float *sin, float *cos) {
                     ^
1 error generated.
make[2]: *** [common/algorithms/CMakeFiles/algorithms.dir/build.make:134: common/algorithms/CMakeFiles/algorithms.dir/parallel_for_for_prefix_sum.cpp.o] Error 1
1 error generated.
make[2]: *** [common/algorithms/CMakeFiles/algorithms.dir/build.make:147: common/algorithms/CMakeFiles/algorithms.dir/parallel_partition.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:466: common/algorithms/CMakeFiles/algorithms.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
builder for '/nix/store/bz97d7ny5gklf93nfj07xmkyls0dr4qi-embree-3.11.0.drv' failed with exit code 2
cannot build derivation '/nix/store/wvsq6dd3qrjzdmvyfyrn15bc791m0gic-blender-2.90.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wvsq6dd3qrjzdmvyfyrn15bc791m0gic-blender-2.90.1.drv' failed


```
