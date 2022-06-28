From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 6.29.3 -> 7.3.1
Date: Tue, 28 Jun 2022 05:00:39 +0000
Message-ID: <179399.c1168223686@nixpkgs.nixlore.dev>
In-Reply-To: <179399@nixpkgs.nixlore.dev>
References: <179399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179399#issuecomment-1168223686
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179399` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- matrix-conduit
- sortmerna

  9 packages failed to build:

- fulcrum
- haskellPackages.corenlp-parser
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- nimPackages.rocksdb
- nimPackages.spry
- rocksdb
- rocksdb_lite
```
[23/633] Building CXX object CMakeFiles/rocksdb-shared.dir/cache/fast_lru_cache.cc.o
FAILED: CMakeFiles/rocksdb-shared.dir/cache/fast_lru_cache.cc.o
/nix/store/r6hlkiia72wxql9q6pcb61rhjz7hrkwr-clang-wrapper-11.1.0/bin/clang++ -DBZIP2 -DHAVE_FULLFSYNC -DLZ4 -DOS_MACOSX -DROCKSDB_LIB_IO_POSIX -DROCKSDB_NO_DYNAMIC_EXTENSION -DROCKSDB_PLATFORM_POSIX -DSNAPPY -DZLIB -DZSTD -Drocksdb_shared_EXPORTS -I/tmp/nix-build-rocksdb-7.3.1.drv-0/source -I/tmp/nix-build-rocksdb-7.3.1.drv-0/source/include -isystem /nix/store/x5jq9b59k12s25jsl986j17s99klrpqc-snappy-1.1.9-dev -W -Wextra -Wall -pthread -Wsign-compare -Wshadow -Wno-unused-parameter -Wno-unused-variable -Woverloaded-virtual -Wnon-virtual-dtor -Wno-missing-field-initializers -Wno-strict-aliasing -Wno-invalid-offsetof -fno-omit-frame-pointer -momit-leaf-frame-pointer -Werror -O3 -DNDEBUG -DROCKSDB_USE_RTTI -fPIC -std=gnu++17 -MD -MT CMakeFiles/rocksdb-shared.dir/cache/fast_lru_cache.cc.o -MF CMakeFiles/rocksdb-shared.dir/cache/fast_lru_cache.cc.o.d -o CMakeFiles/rocksdb-shared.dir/cache/fast_lru_cache.cc.o -c /tmp/nix-build-rocksdb-7.3.1.drv-0/source/cache/fast_lru_cache.cc
In file included from /tmp/nix-build-rocksdb-7.3.1.drv-0/source/cache/fast_lru_cache.cc:10:
/tmp/nix-build-rocksdb-7.3.1.drv-0/source/cache/fast_lru_cache.h:158:3: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
  ~LRUCacheShard() override = default;
  ^
/tmp/nix-build-rocksdb-7.3.1.drv-0/source/cache/fast_lru_cache.cc:457:18: note: in defaulted destructor for 'rocksdb::fast_lru_cache::LRUCacheShard' first required here
      shards_[i].~LRUCacheShard();
                 ^
/tmp/nix-build-rocksdb-7.3.1.drv-0/source/cache/fast_lru_cache.h:158:3: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
  ~LRUCacheShard() override = default;
  ^
1 error generated.
[24/633] Building CXX object CMakeFiles/rocksdb-shared.dir/cache/compressed_secondary_cache.cc.o
[25/633] Building CXX object CMakeFiles/rocksdb-shared.dir/cache/lru_cache.cc.o
FAILED: CMakeFiles/rocksdb-shared.dir/cache/lru_cache.cc.o
/nix/store/r6hlkiia72wxql9q6pcb61rhjz7hrkwr-clang-wrapper-11.1.0/bin/clang++ -DBZIP2 -DHAVE_FULLFSYNC -DLZ4 -DOS_MACOSX -DROCKSDB_LIB_IO_POSIX -DROCKSDB_NO_DYNAMIC_EXTENSION -DROCKSDB_PLATFORM_POSIX -DSNAPPY -DZLIB -DZSTD -Drocksdb_shared_EXPORTS -I/tmp/nix-build-rocksdb-7.3.1.drv-0/source -I/tmp/nix-build-rocksdb-7.3.1.drv-0/source/include -isystem /nix/store/x5jq9b59k12s25jsl986j17s99klrpqc-snappy-1.1.9-dev -W -Wextra -Wall -pthread -Wsign-compare -Wshadow -Wno-unused-parameter -Wno-unused-variable -Woverloaded-virtual -Wnon-virtual-dtor -Wno-missing-field-initializers -Wno-strict-aliasing -Wno-invalid-offsetof -fno-omit-frame-pointer -momit-leaf-frame-pointer -Werror -O3 -DNDEBUG -DROCKSDB_USE_RTTI -fPIC -std=gnu++17 -MD -MT CMakeFiles/rocksdb-shared.dir/cache/lru_cache.cc.o -MF CMakeFiles/rocksdb-shared.dir/cache/lru_cache.cc.o.d -o CMakeFiles/rocksdb-shared.dir/cache/lru_cache.cc.o -c /tmp/nix-build-rocksdb-7.3.1.drv-0/source/cache/lru_cache.cc
In file included from /tmp/nix-build-rocksdb-7.3.1.drv-0/source/cache/lru_cache.cc:10:
/tmp/nix-build-rocksdb-7.3.1.drv-0/source/cache/lru_cache.h:291:11: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
  virtual ~LRUCacheShard() override = default;
          ^
/tmp/nix-build-rocksdb-7.3.1.drv-0/source/cache/lru_cache.cc:674:18: note: in defaulted destructor for 'rocksdb::lru_cache::LRUCacheShard' first required here
      shards_[i].~LRUCacheShard();
                 ^
/tmp/nix-build-rocksdb-7.3.1.drv-0/source/cache/lru_cache.h:291:11: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
  virtual ~LRUCacheShard() override = default;
          ^
1 error generated.
```
