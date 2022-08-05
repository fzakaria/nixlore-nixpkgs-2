From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Fri, 05 Aug 2022 18:41:10 +0000
Message-ID: <185124.rc939105191@nixpkgs.nixlore.dev>
In-Reply-To: <185124.rc937645654@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev> <185124.rc937645654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#discussion_r939105191
X-GitHub-Login: veprbl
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

I mean that if arrow-cpp does (first three trace snippets)
```
find_package(Thrift CONFIG)
```
following by (last trace snippet)
```
find_package(Thrift MODULE)
```
then it's a bug in arrow-cpp.

And, if the comment by the `"-DThrift_SOURCE=AUTO"` is accurate, we were not supposed to use cmake modules for Thrift, but find it with pkg-config. I guess they switched up the things again.
