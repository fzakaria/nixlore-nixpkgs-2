From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cc-wrapper, clang-tools: move libcxx before cflags
Date: Sat, 23 Apr 2022 15:29:15 +0000
Message-ID: <169962.c1107521129@nixpkgs.nixlore.dev>
In-Reply-To: <169962@nixpkgs.nixlore.dev>
References: <169962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169962#issuecomment-1107521129
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks safe to do if the C++ library used is libc++, as I notice in many of its headers that it can handle libc on the path, e.g, for `math.h`:
```
#include_next <math.h>

// redefines some macros from math.h as functions
```
I am not sure about other C++ standard libraries.
