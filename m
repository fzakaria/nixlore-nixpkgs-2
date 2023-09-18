From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: build with c++14
Date: Mon, 18 Sep 2023 11:18:27 +0000
Message-ID: <255844.c1723206499@nixpkgs.nixlore.dev>
In-Reply-To: <255844@nixpkgs.nixlore.dev>
References: <255844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255844#issuecomment-1723206499
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I've just looked through the docs of `g++` and it turns out `gnu++14` is the default C++ version, so in fact we are compiling with C++ 14 after all.

It is actually c++17, to which it was bumped with GCC11: https://www.gnu.org/software/gcc/gcc-11/changes.html.

You can check your own compiler with
```
❯ g++ --version
g++ (GCC) 12.3.0
Copyright (C) 2022 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

❯ g++ -dM -E -x c++  /dev/null | grep -F __cplusplus
#define __cplusplus 201703L
```
