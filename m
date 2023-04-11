From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 11 Apr 2023 07:49:09 +0000
Message-ID: <209870.c1502852843@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1502852843
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think it's even trickier: `compiler-rt/build/lib/fuzzer/libcxx_fuzzer_x86_64/include/c++/v1` provides both `<cstddef>` and `<stddef.h>`. But `<cstddef>` used `#include_next <stddef.h>` instead of `#include <stddef.h>` as a result it never used local copy and used system's one (by accident).

https://reviews.llvm.org/D114786 fixed in in `llvm` by using expected `#include <stddef.h>`. Thus, looks like an `llvm` bug.
