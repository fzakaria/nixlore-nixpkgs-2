From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.4.6 -> 6.10.2
Date: Sat, 18 Jul 2020 06:23:03 +0000
Message-ID: <93363.rc456756254@nixpkgs.nixlore.dev>
In-Reply-To: <93363.patch.49581587c20e@nixpkgs.nixlore.dev>
References: <93363@nixpkgs.nixlore.dev> <93363.patch.49581587c20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93363#discussion_r456756254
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

What's the reason to propagate these dependencies? They don't seem to leak through public rocksdb headers?
