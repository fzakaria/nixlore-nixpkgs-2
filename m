From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdrant: init at 0.9.1
Date: Sun, 28 Aug 2022 15:52:17 +0000
Message-ID: <188617.c1229491797@nixpkgs.nixlore.dev>
In-Reply-To: <188617@nixpkgs.nixlore.dev>
References: <188617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188617#issuecomment-1229491797
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
running: "/nix/store/md0r2kkc0wg2gk18aaim529krci9kv3w-clang-wrapper-11.1.0/bin/c++" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-arch" "x86_64" "-I" "rocksdb/include/" "-I" "rocksdb/" "-I" "rocksdb/third-party/gtest-1.8.1/fused-src/" "-I" "snappy/" "-I" "." "-Wall" "-Wextra" "-std=c++17" "-Wsign-compare" "-Wsh
  cargo:warning=In file included from rocksdb/cache/fast_lru_cache.cc:10:
  cargo:warning=rocksdb/cache/fast_lru_cache.h:165:3: error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
  cargo:warning=  ~LRUCacheShard() override = default;
  cargo:warning=  ^
  cargo:warning=rocksdb/cache/fast_lru_cache.cc:439:18: note: in defaulted destructor for 'rocksdb::fast_lru_cache::LRUCacheShard' first required here
  cargo:warning=      shards_[i].~LRUCacheShard();
  cargo:warning=                 ^
  cargo:warning=rocksdb/cache/fast_lru_cache.h:165:3: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
  cargo:warning=  ~LRUCacheShard() override = default;
  cargo:warning=  ^
  cargo:warning=1 error generated.
  exit status: 1
```

This will be because we still use the macos 10.12 (?) sdk on x86_64.
