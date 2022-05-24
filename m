From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mni_autoreg: pull upstream workaround for -fno-common toolchains
Date: Tue, 24 May 2022 20:57:54 +0000
Message-ID: <173992.c1136425035@nixpkgs.nixlore.dev>
In-Reply-To: <173992@nixpkgs.nixlore.dev>
References: <173992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173992#issuecomment-1136425035
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vaguely remember I tried it initially. Tried it again and remembered it fails to build from `master`:
```
git/mni_autoreg $ nix build -L --impure --expr 'with import <nixpkgs> {}; mni_autoreg.overrideAttrs (_: { src = ./.; })'
...
mni_autoreg-unstable> [  4%] Building C object minctracc/CMakeFiles/_minctracc.dir/Optimize/obj_fn_mutual_info.c.o
mni_autoreg-unstable> In file included from /build/mni_autoreg/minctracc/Optimize/obj_fn_mutual_info.c:90:
mni_autoreg-unstable> /build/mni_autoreg/minctracc/Optimize/obj_fn_mutual_info.c: In function 'blur_pdf':
mni_autoreg-unstable> /build/mni_autoreg/minctracc/Include/local_macros.h:22:41: error: expected ')' before 'ALLOC_SOURCE_LINE'
mni_autoreg-unstable>    22 |                          sizeof(*(ptr)) ALLOC_SOURCE_LINE )
mni_autoreg-unstable>       |                                         ^~~~~~~~~~~~~~~~~
```
