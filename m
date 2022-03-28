From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse 21.8.12.29 -> 22.3.2.2
Date: Mon, 28 Mar 2022 14:54:17 +0000
Message-ID: <164732.rc836524344@nixpkgs.nixlore.dev>
In-Reply-To: <164732.rc835905291@nixpkgs.nixlore.dev>
References: <164732@nixpkgs.nixlore.dev> <164732.rc835905291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164732#discussion_r836524344
X-GitHub-Login: SuperSandro2000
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

Glad that you asked.

I though about doing it like this:

https://www.github.com/NixOS/nixpkgs/blob/2f1e03cb2b4ce0d8823199f260e619bf4d19a6b5/pkgs/top-level/all-packages.nix#L992

``` 
afl = callPackage ../tools/security/afl {
  stdenv = clangStdenv;
};
```
