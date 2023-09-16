From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: Building with `clang++` using `libcxx`/`-stdlib=libc++` fails
Date: Sat, 16 Sep 2023 13:06:42 +0000
Message-ID: <214524.c1722226652@nixpkgs.nixlore.dev>
In-Reply-To: <214524@nixpkgs.nixlore.dev>
References: <214524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1722226652
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pwaller sorry for bothering you, turns out it wasn't really this issue. Using my limited knowledge on the matter from what I understand, `$src/libcxxabi/include/__cxxabi_config.h` is not installed to `$dev/include` like `$src/libcxxabi/include/cxxabi.h`.
>
> Now, turns out `${libcxx.dev}/include/c++/v1` (and `${libcxx.dev}/include`) is a default system header path (for CXX of course) and so is `${libcxxabi.dev}/include` BUT `${libcxxabi.dev}/include/c++/v1` is not so if one were to `#include <cxxabi.h>` they would just run into `#include <__cxxabi_config.h> not found` since that is nowhere to be found.
>
> There are two solutions to this
>
>     1. Either `${libcxxabi.dev}/include/c++/v1` is added as a system header path like `${libcxx.dev}/include/c++/v1`
>
>     2. Or we simply just install everything under `$src/libcxxabi/include` on non darwin systems as well. I actually do not know why these are all not copied on non darwin systems.
>
>
> Please correct me if wrong. I might be completely wrong.

check https://github.com/NixOS/nixpkgs/pull/216273
