From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Thu, 04 Aug 2022 16:51:46 +0000
Message-ID: <185124.rc938036388@nixpkgs.nixlore.dev>
In-Reply-To: <185124.rc937645654@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev> <185124.rc937645654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#discussion_r938036388
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/thrift.patch b/pkgs/development/libraries/arrow-cpp/thrift.patch
> @@ -0,0 +1,16 @@
> [...]
> +   HANDLE_COMPONENTS)
> + 
> + if(Thrift_FOUND)
> +-  if(ARROW_THRIFT_USE_SHARED)
> +-    add_library(thrift::thrift SHARED IMPORTED)
> +-  else()
> +-    add_library(thrift::thrift STATIC IMPORTED)
> +-  endif()

Thanks. Adding `--trace` was helpful.

It looks like arrow invokes `find_package(Thrift)`

```
arrow-cpp> /build/apache-arrow-9.0.0/cpp/cmake_modules/ThirdpartyToolchain.cmake(257):  find_package(${FIND_PACKAGE_ARGUMENTS} )
```

which invokes `thrift`'s `ThriftConfig.cmake`:

```
arrow-cpp> /nix/store/0g5hv59vjfh7yfd2csymp9czznis7y73-thrift-0.16.0/lib/cmake/thrift/ThriftConfig.cmake(53):  if(NOT TARGET thrift::thrift )
```

and that invokes `thriftTargets.cmake` which creates the `thrift::thrift` target:

```
arrow-cpp> /nix/store/0g5hv59vjfh7yfd2csymp9czznis7y73-thrift-0.16.0/lib/cmake/thrift/thriftTargets.cmake(54):  add_library(thrift::thrift STATIC IMPORTED )
```

Some time after that creation of a duplicate target `thrift::thrift` is attempted by arrow:

```
arrow-cpp> /build/apache-arrow-9.0.0/cpp/cmake_modules/FindThrift.cmake(139):  add_library(thrift::thrift SHARED IMPORTED )
```
