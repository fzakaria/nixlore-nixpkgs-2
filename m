From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost159: fix build on aarch64-darwin
Date: Mon, 09 May 2022 01:52:14 +0000
Message-ID: <160000.c1120550427@nixpkgs.nixlore.dev>
In-Reply-To: <160000@nixpkgs.nixlore.dev>
References: <160000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160000#issuecomment-1120550427
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` is still running, but `percona-xtrabackup_2_4` fails with:
```
[ 35%] Building C object storage/heap/CMakeFiles/heap_embedded.dir/hp_clear.c.o
In file included from /build/source/storage/innobase/include/ha_prototypes.h:32,
                 from /build/source/storage/innobase/api/api0api.cc:27:
/build/source/storage/innobase/include/univ.i:416:33: error: unnamed scoped enum is not allowed
  416 | #define byte                    unsigned char
      |                                 ^~~~~~~~
/build/source/storage/innobase/include/univ.i:416:33: error: expected identifier before 'unsigned'
In file included from /nix/store/1wbkdhc44n09f6mhdw7y0d8dlkck29m9-gcc-11.2.0/include/c++/11.2.0/pstl/glue_algorithm_defs.h:13,
                 from /nix/store/1wbkdhc44n09f6mhdw7y0d8dlkck29m9-gcc-11.2.0/include/c++/11.2.0/algorithm:74,
                 from /build/source/storage/innobase/include/ut0ut.ic:26,
                 from /build/source/storage/innobase/include/ut0ut.h:626,
                 from /build/source/storage/innobase/include/univ.i:589,
                 from /build/source/storage/innobase/include/ha_prototypes.h:32,
                 from /build/source/storage/innobase/api/api0api.cc:27:
/nix/store/1wbkdhc44n09f6mhdw7y0d8dlkck29m9-gcc-11.2.0/include/c++/11.2.0/functional:979:19: error: expected unqualified-id before ':' token
  979 |   enum class byte : unsigned char;
      |                   ^
[ 35%] Building CXX object storage/myisam/CMakeFiles/myisam_embedded.dir/ha_myisam.cc.o
[ 35%] Building C object storage/heap/CMakeFiles/heap.dir/hp_close.c.o
[ 35%] Building C object storage/heap/CMakeFiles/heap_embedded.dir/hp_close.c.o
In file included from /build/source/storage/innobase/include/ha_prototypes.h:32,
                 from /build/source/storage/innobase/api/api0misc.cc:27:
/build/source/storage/innobase/include/univ.i:416:33: error: unnamed scoped enum is not allowed
  416 | #define byte                    unsigned char
      |                                 ^~~~~~~~
/build/source/storage/innobase/include/univ.i:416:33: error: expected identifier before 'unsigned'
In file included from /nix/store/1wbkdhc44n09f6mhdw7y0d8dlkck29m9-gcc-11.2.0/include/c++/11.2.0/pstl/glue_algorithm_defs.h:13,
                 from /nix/store/1wbkdhc44n09f6mhdw7y0d8dlkck29m9-gcc-11.2.0/include/c++/11.2.0/algorithm:74,
                 from /build/source/storage/innobase/include/ut0ut.ic:26,
                 from /build/source/storage/innobase/include/ut0ut.h:626,
                 from /build/source/storage/innobase/include/univ.i:589,
                 from /build/source/storage/innobase/include/ha_prototypes.h:32,
                 from /build/source/storage/innobase/api/api0misc.cc:27:
/nix/store/1wbkdhc44n09f6mhdw7y0d8dlkck29m9-gcc-11.2.0/include/c++/11.2.0/functional:979:19: error: expected unqualified-id before ':' token
  979 |   enum class byte : unsigned char;
      |                   ^
```
