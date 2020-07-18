From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.4.6 -> 6.10.2
Date: Sat, 18 Jul 2020 12:40:10 +0000
Message-ID: <93363.rc456786198@nixpkgs.nixlore.dev>
In-Reply-To: <93363.rc456756254@nixpkgs.nixlore.dev>
References: <93363@nixpkgs.nixlore.dev> <93363.rc456756254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93363#discussion_r456786198
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -6,37 +6,26 @@
> [...]
> -      sha256 = "1f2wg9kqlmf2hiiihmbp8m5fr2wnn7896g6i9yg9hdgi40pw30w6";
> -    })
> -  ];
> -
> -  postPatch = ''
> -    substituteInPlace CMakeLists.txt --replace "find_package(zlib " "find_package(ZLIB "
> -  '';
> +  propagatedBuildInputs = [ bzip2 lz4 snappy zlib zstd ];

I don't think that these dependencies are introduced through rocksdb. The rocksdb API does not export zstd/lz4/snappy types, so how could downstream dependencies require this by using rocksdb (unless they are using a rocksdb static library, which they probably shouldn't do)?

* `ceph` uses lz4 and snappy itself, so these dependencies probably do not come from its rocksdb dependency (unless the version of rocksdb that is vendored as a submodule is compiled).
* I didn't check the full dependency graph for `blockbook`, but the Go module that is used as a rocksdb bindings does not use e.g. snappy. I think there may just be other dependencies that use these libraries.
* `sortmerna` currently build fine without these dependencies? The only overlapping dependency it uses is `zlib`, but SortMeRNA uses zlib itself: 

```
❯ git grep zlib | grep '\.cpp'
src/sortmerna/options.cpp:#include "zlib.h"
src/sortmerna/readstats.cpp:#include "zlib.h
```

IMO, you should really convince yourself that propagated dependencies are necessary as a last resort. Unnecessary propagated dependencies hide underspecification of dependencies in downstream derivations.
