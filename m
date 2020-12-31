From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: fix installPhase bug skipping hooks
Date: Thu, 31 Dec 2020 08:31:37 +0000
Message-ID: <107967.c752888134@nixpkgs.nixlore.dev>
In-Reply-To: <107967@nixpkgs.nixlore.dev>
References: <107967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107967#issuecomment-752888134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107967` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- cq-editor
- pdal
- sysdig

  18 packages failed to build:

- blender
- bowtie2
- embree
- inkcut
- opencascade
- openimagedenoise
- python37Packages.cadquery
- python37Packages.enamlx
- python37Packages.pythonocc-core
- python37Packages.tiledb
- python38Packages.enamlx
- python38Packages.pythonocc-core
- python38Packages.tiledb
- python39Packages.enamlx
- python39Packages.pythonocc-core
- smesh
- tbb
- tiledb

tbb
```
builder for '/nix/store/9hdjax71b6vkhg5p4zhdgf31fhzwghgn-tbb-2019_U9.drv' failed with exit code 2; last 10 log lines:
tbb::internal::micro_queue::assign(tbb::internal::micro_queue const&, tbb::internal::concurrent_queue_base_v3&,
tbb::internal::concurrent_queue_base_v3::copy_specifics) in concurrent_queue.o
tbb::internal::concurrent_queue_base_v3::~concurrent_queue_base_v3() in concurrent_queue.o
tbb::internal::concurrent_queue_base_v3::internal_insert_item(void const*,
tbb::internal::concurrent_queue_base_v3::copy_specifics) in concurrent_queue.o
tbb::internal::concurrent_queue_base_v3::internal_pop(void*) in concurrent_queue.o
...
ld: symbol(s) not found for architecture i386
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [../../build/Makefile.tbb:103: libtbb_debug.dylib] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-tbb-2019_U9.drv-0/source/build/macos_ia32_clang_cc7.1.0_os_debug'
make: *** [Makefile:28: tbb] Error 2
```
