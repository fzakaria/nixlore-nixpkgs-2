From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arrow-cpp: add flight feature flag
Date: Thu, 04 Nov 2021 15:52:57 +0000
Message-ID: <144609.rc742973941@nixpkgs.nixlore.dev>
In-Reply-To: <144609.patch.5b3d97dc1ed2@nixpkgs.nixlore.dev>
References: <144609@nixpkgs.nixlore.dev> <144609.patch.5b3d97dc1ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144609#discussion_r742973941
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -1,8 +1,9 @@
> [...]
> -, autoconf, boost, brotli, cmake, flatbuffers, gflags, glog, gtest, lz4
> -, perl, python3, rapidjson, re2, snappy, thrift, tzdata , utf8proc, which
> -, zlib, zstd
> +, autoconf, boost, brotli, c-ares, cmake, flatbuffers, gflags, glog, grpc
> +, gtest, libnsl, lz4, openssl, perl, protobuf, python3, rapidjson, re2, snappy
> +, thrift, tzdata, utf8proc, which, zlib, zstd
>  , enableShared ? !stdenv.hostPlatform.isStatic
> +, enableFlight ? true

```suggestion
, enableFlight ? !stdenv.isDarwin # libnsl is not supported on darwin
```
