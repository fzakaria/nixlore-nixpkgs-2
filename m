From: "maxwindiff" <maxwindiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mariadb: fix invalid PLUGIN_AUTH_PAM value
Date: Tue, 09 Nov 2021 03:21:44 +0000
Message-ID: <145159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145159
X-GitHub-Login: maxwindiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix CMake build error on Mac:

```
CMake Error at cmake/plugin.cmake:108 (MESSAGE):
  Invalid value for PLUGIN_AUTH_PAM
Call Stack (most recent call first):
  plugin/auth_pam/CMakeLists.txt:41 (MYSQL_ADD_PLUGIN)
```

Based on https://mariadb.com/kb/en/specifying-which-plugins-to-build/, valid values of the flag are `YES`,`NO`,`STATIC`,`DYNAMIC`,`AUTO`. I believe the `OFF` is supposed to be `NO`.

###### Things done

I tried building the package locally using `nix-env -i mariadb.server -f $PWD`. It did allow the build process to get pass the configuration phase, but unfortunately I couldn't complete the build as it ran into a compilation error in RocksDB, which seem to be an M1 Mac problem. That said, I think the `PLUGIN_AUTH_PAM` flag still need be changed.

```[ 35%] Building CXX object storage/rocksdb/CMakeFiles/rocksdblib.dir/rocksdb/util/murmurhash.cc.o
/tmp/nix-build-mariadb-server-10.6.3.drv-1/mariadb-10.6.3/storage/rocksdb/rocksdb/util/crc32c.cc:500:18: error: use of undeclared identifier 'isSSE42'
  has_fast_crc = isSSE42();
                 ^
/tmp/nix-build-mariadb-server-10.6.3.drv-1/mariadb-10.6.3/storage/rocksdb/rocksdb/util/crc32c.cc:1230:7: error: use of undeclared identifier 'isSSE42'
  if (isSSE42()) {
      ^
/tmp/nix-build-mariadb-server-10.6.3.drv-1/mariadb-10.6.3/storage/rocksdb/rocksdb/util/crc32c.cc:1231:9: error: use of undeclared identifier 'isPCLMULQDQ'
    if (isPCLMULQDQ()) {
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145159
base-commit: 15ca270fb0258fffd6411d41ad065efef26ed7f9
