From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: don't build shared libraries in static build
Date: Sun, 24 Apr 2022 14:42:00 +0000
Message-ID: <170042.c1107855180@nixpkgs.nixlore.dev>
In-Reply-To: <170042@nixpkgs.nixlore.dev>
References: <170042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170042#issuecomment-1107855180
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests also fail in the `pkgsMusl` case. Don't know if we should do something about that too.

Yeah, I'm not sure what's going on here:
```
running tests
check flags: -j32 -l32 test
[0/1] Running tests...
Test project /build/source/build
    Start 1: test-api
    Start 2: test-api-fill
    Start 3: test-stress
1/3 Test #1: test-api .........................***Failed    0.00 sec
Error loading shared library libmimalloc.so.2: No such file or directory (needed by /build/source/build/mimalloc-test-api)
Error relocating /build/source/build/mimalloc-test-api: mi_usable_size: symbol not found
Error relocating /build/source/build/mimalloc-test-api: mi_option_disable: symbol not found
(...)
```

I've tried to build `pkgsMusl.mimalloc` locally and from what I can see, the `mimalloc-test-api` binary depends on `libmimalloc.so.2` but is not able to find it (it's in the same `build` directory as the binary).

On regular Linux distros, at least many years ago if I remember correctly, I think `autotools` would basically create a wrapper script for locally-built binaries setting the `LD_LIBRARY_PATH` environment variable pointing to where the locally-built dynamically libraries reside (i.e. prior to being installed), to avoid this problem.

I'm not sure why CMake is not doing that. CMake has some documentation on this:
https://gitlab.kitware.com/cmake/community/-/wikis/doc/cmake/RPATH-handling

But I'm not sure what's going wrong here. I haven't seen any similar issue in the mimalloc bug tracker.
Since the tests work correctly when build against glibc, perhaps this is a problem with musl's linker or something specific to nixpkgs or nixpkgs+musl?

The workaround would be, of course, to disable running tests when linking against musl (they don't even build correctly when statically linking musl, so...).
