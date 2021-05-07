From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: don't enable LTO on darwin
Date: Fri, 07 May 2021 18:02:30 +0000
Message-ID: <122058.c834660428@nixpkgs.nixlore.dev>
In-Reply-To: <122058@nixpkgs.nixlore.dev>
References: <122058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122058#issuecomment-834660428
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built fine for me on x86_64-darwin, but I did get a few test failures. My mac is old and clunky, so it could be that.

```
builder for '/nix/store/ia2ns7izrbkdw3s75cxhykgaqk7dgx57-igraph-0.9.3.drv' failed with exit code 2; last 10 log lines:
         369 - test::scg3 (Failed)
      381 - test::igraph_adjacency_spectral_embedding (Failed)
  Errors while running CTest
  make[3]: *** [tests/CMakeFiles/check.dir/build.make:77: tests/CMakeFiles/check] Error 8
  make[3]: Leaving directory '/private/tmp/nix-build-igraph-0.9.3.drv-0/source/build'
  make[2]: *** [CMakeFiles/Makefile2:6072: tests/CMakeFiles/check.dir/all] Error 2
  make[2]: Leaving directory '/private/tmp/nix-build-igraph-0.9.3.drv-0/source/build'
  make[1]: *** [CMakeFiles/Makefile2:6079: tests/CMakeFiles/check.dir/rule] Error 2
  make[1]: Leaving directory '/private/tmp/nix-build-igraph-0.9.3.drv-0/source/build'
  make: *** [Makefile:2751: check] Error 2
```

A lot of the errors look like this. Probably unrelated to this PR
```
igraph> 311/393 Test #314: test::igraph_eigen_matrix2.........................***Failed    0.09 sec
igraph> dyld: lazy symbol binding failed: Symbol not found: _dgeev_
igraph> Referenced from: /private/tmp/nix-build-igraph-0.9.3.drv-0/source/build/src/libigraph.0.dylib
igraph> Expected in: /usr/lib/libblas.dylib
igraph> dyld: Symbol not found: _dgeev_
igraph> Referenced from: /private/tmp/nix-build-igraph-0.9.3.drv-0/source/build/src/libigraph.0.dylib
igraph> Expected in: /usr/lib/libblas.dylib
```
