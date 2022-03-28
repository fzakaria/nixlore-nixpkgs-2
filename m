From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse 21.8.12.29 -> 22.3.2.2
Date: Mon, 28 Mar 2022 13:13:56 +0000
Message-ID: <164732.rc836416221@nixpkgs.nixlore.dev>
In-Reply-To: <164732.rc835905291@nixpkgs.nixlore.dev>
References: <164732@nixpkgs.nixlore.dev> <164732.rc835905291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164732#discussion_r836416221
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -1,23 +1,23 @@
> [...]
>  , icu, jemalloc, libcpuid, libxml2, lld, llvm, lz4, libmysqlclient, openssl, perl
>  , poco, protobuf, python3, rapidjson, re2, rdkafka, readline, sparsehash, unixODBC
>  , xxHash, zstd
>  , nixosTests
>  }:
>  
> -stdenv.mkDerivation rec {
> +llvmPackages_13.stdenv.mkDerivation rec {

Just to confirm we're on the same page, you mean something like this?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/zookeeper/default.nix#L2-L6
