From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.4.6 -> 6.10.2
Date: Sat, 18 Jul 2020 11:05:05 +0000
Message-ID: <93363.rc456778500@nixpkgs.nixlore.dev>
In-Reply-To: <93363.rc456756254@nixpkgs.nixlore.dev>
References: <93363@nixpkgs.nixlore.dev> <93363.rc456756254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93363#discussion_r456778500
X-GitHub-Login: prusnak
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

See https://github.com/NixOS/nixpkgs/pull/82690#issuecomment-600400102 and the subsequent comments.

Looking at some packages that use rocksdb as a dependency, they seem to add (some of) these into their `buildInputs` indicating (some of) these really need to be included in the build:

* https://github.com/NixOS/nixpkgs/blob/9b195c5369b906825134aafce59744e89b85bd37/pkgs/servers/blockbook/default.nix#L29
* https://github.com/NixOS/nixpkgs/blob/9b195c5369b906825134aafce59744e89b85bd37/pkgs/tools/filesystems/ceph/default.nix#L148

To me it seems better to pull in these deps via rocksdb although I can totally see this method might pull a couple of extra things that are not required for these particular builds (zstd for example).
