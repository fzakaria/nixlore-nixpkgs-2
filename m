From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.23.3 -> 6.25.3
Date: Fri, 29 Oct 2021 21:17:27 +0000
Message-ID: <143524.c955053331@nixpkgs.nixlore.dev>
In-Reply-To: <143524@nixpkgs.nixlore.dev>
References: <143524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143524#issuecomment-955053331
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15 `rocksdb_lite` fails with

```
/nix/store/s5yid9p7xgdn2bnh6yys2817y1a71jpr-clang-wrapper-7.1.0/bin/clang++ -DBZIP2 -DHAVE_PCLMUL -DHAVE_SSE42 -DLZ4 -DOS_MACOSX -DROCKSDB_LIB_IO_POSIX -DROCKSDB_LITE -DROCKSDB_NO_DYNAMIC_EXTENSION -DROCKSDB_PLATFORM_POSIX -DROCKSDB_SUPPORT_THREAD_LOCAL -DSNAPPY -DZLIB -DZSTD -Drocksdb_shared_EXPORTS -I/tmp/nix-build-rocksdb-6.25.3.drv-1/source -I/tmp/nix-build-rocksdb-6.25.3.drv-1/source/include -isystem /nix/store/aas4axhk2rsjj7xjm6pjka7pcqh3fd6z-snappy-1.1.8-dev -W -Wextra -Wall -pthread -Wsign-compare -Wshadow -Wno-unused-parameter -Wno-unused-variable -Woverloaded-virtual -Wnon-virtual-dtor -Wno-missing-field-initializers -Wno-strict-aliasing -fno-omit-frame-pointer -momit-leaf-frame-pointer -Werror -fno-exceptions -Os -O3 -DNDEBUG -DROCKSDB_USE_RTTI -fPIC -std=gnu++11 -MD -MT CMakeFiles/rocksdb-shared.dir/db/arena_wrapped_db_iter.cc.o -MF CMakeFiles/rocksdb-shared.dir/db/arena_wrapped_db_iter.cc.o.d -o CMakeFiles/rocksdb-shared.dir/db/arena_wrapped_db_iter.cc.o -c /tmp/nix-build-rocksdb-6.25.3.drv-1/source/db/arena_wrapped_db_iter.cc
In file included from /tmp/nix-build-rocksdb-6.25.3.drv-1/source/db/arena_wrapped_db_iter.cc:10:
In file included from /tmp/nix-build-rocksdb-6.25.3.drv-1/source/db/arena_wrapped_db_iter.h:13:
In file included from /tmp/nix-build-rocksdb-6.25.3.drv-1/source/db/db_impl/db_impl.h:24:
In file included from /tmp/nix-build-rocksdb-6.25.3.drv-1/source/db/compaction/compaction_job.h:20:
/tmp/nix-build-rocksdb-6.25.3.drv-1/source/db/blob/blob_file_completion_callback.h:87:19: error: private field 'sst_file_manager_' is not used [-Werror,-Wunused-private-field]
  SstFileManager* sst_file_manager_;
                  ^
/tmp/nix-build-rocksdb-6.25.3.drv-1/source/db/blob/blob_file_completion_callback.h:88:22: error: private field 'mutex_' is not used [-Werror,-Wunused-private-field]
  InstrumentedMutex* mutex_;
                     ^
/tmp/nix-build-rocksdb-6.25.3.drv-1/source/db/blob/blob_file_completion_callback.h:89:17: error: private field 'error_handler_' is not used [-Werror,-Wunused-private-field]
  ErrorHandler* error_handler_;
                ^
3 errors generated.
ninja: build stopped: subcommand failed.
```

and `electrs` fails with

```
   Compiling electrs-rocksdb v0.15.0-e1
error[E0308]: mismatched types
   --> /private/tmp/nix-build-electrs-0.9.1.drv-0/electrs-0.9.1-vendor.tar.gz/electrs-rocksdb/src/db_options.rs:477:56
    |
477 |                 ffi::rocksdb_filterpolicy_create_bloom(bits_per_key)
    |                                                        ^^^^^^^^^^^^ expected `f64`, found `i32`
    |
help: you can convert an `i32` to an `f64`, producing the floating point representation of the integer
    |
477 |                 ffi::rocksdb_filterpolicy_create_bloom(bits_per_key.into())
    |                                                        ^^^^^^^^^^^^^^^^^^^

error[E0308]: mismatched types
   --> /private/tmp/nix-build-electrs-0.9.1.drv-0/electrs-0.9.1-vendor.tar.gz/electrs-rocksdb/src/db_options.rs:479:61
    |
479 |                 ffi::rocksdb_filterpolicy_create_bloom_full(bits_per_key)
    |                                                             ^^^^^^^^^^^^ expected `f64`, found `i32`
    |
help: you can convert an `i32` to an `f64`, producing the floating point representation of the integer
    |
479 |                 ffi::rocksdb_filterpolicy_create_bloom_full(bits_per_key.into())
    |                                                             ^^^^^^^^^^^^^^^^^^^

For more information about this error, try `rustc --explain E0308`.
error: could not compile `electrs-rocksdb` due to 2 previous errors
```
