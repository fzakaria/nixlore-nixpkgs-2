From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.4.6 -> 6.10.2
Date: Sat, 18 Jul 2020 14:14:07 +0000
Message-ID: <93363.rc456793909@nixpkgs.nixlore.dev>
In-Reply-To: <93363.rc456756254@nixpkgs.nixlore.dev>
References: <93363@nixpkgs.nixlore.dev> <93363.rc456756254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93363#discussion_r456793909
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

Scratch that, it was not `sortmerna`'s cmake files. But I have found the real culprit. `sortmerna` uses `rocksdb`'s CMake file, which also contains:

```
set_target_properties(RocksDB::rocksdb-shared PROPERTIES
  INTERFACE_INCLUDE_DIRECTORIES "/nix/store/776p1v120ij0vhv5xdb65g0qqd6wxbf2-rocksdb-6.10.2/include"
  INTERFACE_LINK_LIBRARIES "snappy::snappy;ZLIB::ZLIB;/nix/store/nsfb8xdr47sxsfsa2bp0zf1kcm959z48-bzip2-1.0.6.0.1/lib/libbz2.so;lz4::lz4;zstd::zstd;-lpthread"
)
```

This is wrong, `INTERFACE_LINK_LIBRARIES` should not be there. I have a fix for this. Do you mind if I push it to this PR?
