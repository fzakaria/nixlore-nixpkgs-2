From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.wsgiproxy2: 0.4.2 -> 0.5.1
Date: Sun, 29 May 2022 14:12:38 +0000
Message-ID: <175281.c1140457773@nixpkgs.nixlore.dev>
In-Reply-To: <175281@nixpkgs.nixlore.dev>
References: <175281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175281#issuecomment-1140457773
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that `ceph` is broken on `master`.

```bash
   46 |     IOOptions io_opts;
      |               ^~~~~~~
[100%] Linking CXX static library librocksdb.a
[100%] Built target rocksdb
[ 25%] Performing install step for 'rocksdb_ext'
[ 25%] Completed 'rocksdb_ext'
[ 25%] Built target rocksdb_ext
make: *** [Makefile:146: all] Error 2
error: builder for '/nix/store/3r9k3a8y1c03ylgy8a6fz9gw7hx00ylh-ceph-16.2.7.drv' failed with exit code 2;
       last 10 log lines:
       > /build/ceph-16.2.7/src/rocksdb/env/composite_env_wrapper.h:48:25: note: by argument 3 of type 'const rocksdb::IOOptions&' to 'rocksdb::IOStatus (rocksdb::FSSequentialFile::)(size_t, const rocksdb::IOOptions&, rocksdb::Slice*, char*, rocksdb::IODebugContext*)' {aka 'rocksdb::IOStatus (rocksdb::FSSequentialFile::)(long unsigned int, const rocksdb::IOOptions&, rocksdb::Slice*, char*, rocksdb::IODebugContext*)'}
       > /build/ceph-16.2.7/src/rocksdb/env/composite_env_wrapper.h:46:15: note: 'io_opts' declared here
       >    46 |     IOOptions io_opts;
       >       |               ^~~~~~~
       > [100%] Linking CXX static library librocksdb.a
       > [100%] Built target rocksdb
       > [ 25%] Performing install step for 'rocksdb_ext'
       > [ 25%] Completed 'rocksdb_ext'
       > [ 25%] Built target rocksdb_ext
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/3r9k3a8y1c03ylgy8a6fz9gw7hx00ylh-ceph-16.2.7.drv'.
```
