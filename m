From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 30 Jun 2026 17:58:15 +0000
Message-ID: <205690.c4846458992@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4846458992
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have observed issue in #537105 where `__structuredAttrs = true` clobbers/removes `cmakeFlags`, doesn't propagate to `configurePhase`, and causes build to fail:

with `__structuredAttrs = true` (build failure):
```
# NIX_PATH=nixpkgs=/path/to/debtquity/nixpkgs nix build --log-format internal-json -v --impure --expr 'with (import <nixpkgs> { }); rocksdb.overrideAttrs { __structuredAttrs = true; }' --system aarch64-linux |& nom --json
...
rocksdb-aarch64-linux> cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1/share/doc/rocksdb -DCMAKE_INSTALL_INFODIR=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1/lib -DCMAKE_STRIP=/nix/store/lx4f4lvm5hrbxbils30ssjal1jz9yxgh-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/lx4f4lvm5hrbxbils30ssjal1jz9yxgh-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/lx4f4lvm5hrbxbils30ssjal1jz9yxgh-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/za1026frq5hxjd5nhd2zj72xklzgpivh-rocksdb-10.10.1
...
```
with `__structuredAttrs = false` (build succeeds):
```
# NIX_PATH=nixpkgs=/path/to/debtquity/nixpkgs nix build --log-format internal-json -v --impure --expr 'with (import <nixpkgs> { }); rocksdb.overrideAttrs { __structuredAttrs = false; }' --system aarch64-linux |& nom --json
...
rocksdb-aarch64-linux> cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1/share/doc/rocksdb -DCMAKE_INSTALL_INFODIR=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1/lib -DCMAKE_STRIP=/nix/store/lx4f4lvm5hrbxbils30ssjal1jz9yxgh-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/lx4f4lvm5hrbxbils30ssjal1jz9yxgh-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/lx4f4lvm5hrbxbils30ssjal1jz9yxgh-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/jjqlgmz9g06hw5y40kgzany2c22dbjhw-rocksdb-10.10.1 -DPORTABLE=1 -DWITH_JEMALLOC=0 -DWITH_LIBURING=1 -DWITH_JNI=0 -DWITH_BENCHMARK_TOOLS=0 -DWITH_TESTS=1 -DWITH_TOOLS=0 -DWITH_CORE_TOOLS=1 -DWITH_BZ2=1 -DWITH_LZ4=1 -DWITH_SNAPPY=1 -DWITH_ZLIB=1 -DWITH_ZSTD=1 -DWITH_GFLAGS=0 -DUSE_RTTI=1 -DROCKSDB_INSTALL_ON_WINDOWS=YES -DFAIL_ON_WARNINGS=NO
...
```
Is #442017 supposed to resolve this?
