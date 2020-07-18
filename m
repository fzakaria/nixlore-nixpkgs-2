From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.4.6 -> 6.10.2
Date: Sat, 18 Jul 2020 14:02:17 +0000
Message-ID: <93363.rc456792995@nixpkgs.nixlore.dev>
In-Reply-To: <93363.rc456756254@nixpkgs.nixlore.dev>
References: <93363@nixpkgs.nixlore.dev> <93363.rc456756254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93363#discussion_r456792995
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

OK, I updated this PR to not change `buildInputs` to `propagatedBuildInputs` in b443d7ecf44cd753b8ceaab4fa891cfd09325c5c
