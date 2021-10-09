From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: fix non-x86 build
Date: Sat, 09 Oct 2021 17:14:51 +0000
Message-ID: <141009.rc725512837@nixpkgs.nixlore.dev>
In-Reply-To: <141009.patch.454f2ec2f0ec@nixpkgs.nixlore.dev>
References: <141009@nixpkgs.nixlore.dev> <141009.patch.454f2ec2f0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141009#discussion_r725512837
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -22,10 +22,10 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      boost brotli capnproto cctz clang-unwrapped double-conversion
> -    icu jemalloc libcpuid libxml2 lld llvm lz4 libmysqlclient openssl perl
> +    icu jemalloc libxml2 lld llvm lz4 libmysqlclient openssl perl
>      poco protobuf python3 rapidjson re2 rdkafka readline sparsehash unixODBC
>      xxHash zstd
> -  ];
> +  ] ++ lib.optional stdenv.isx86_64 libcpuid;

based on libcpuid's meta.platforms, I think this should be
```suggestion
  ] ++ lib.optional stdenv.hostPlatform.isx86 libcpuid;
```
