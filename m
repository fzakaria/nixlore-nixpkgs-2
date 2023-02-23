From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang_15: add nostdlibinc flag
Date: Thu, 23 Feb 2023 14:48:09 +0000
Message-ID: <217825.rc1115800932@nixpkgs.nixlore.dev>
In-Reply-To: <217825.patch.c094509f52fc@nixpkgs.nixlore.dev>
References: <217825@nixpkgs.nixlore.dev> <217825.patch.c094509f52fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217825#discussion_r1115800932
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/clang/add-nostdlibinc-flag.patch b/pkgs/development/compilers/llvm/13/clang/add-nostdlibinc-flag.patch
> @@ -1,18 +0,0 @@
> -diff --git a/lib/Driver/Driver.cpp b/lib/Driver/Driver.cpp

nit, feel free to ignore: I think it'd be useful to have a comment on this patch file giving a little context about why this is required; maybe an abbreviated version of what's in [this comment](https://github.com/NixOS/nixpkgs/issues/191152#issuecomment-1429029003), something like:

```text
`--gcc-toolchain` causes `libstdc++` paths from `gcc` to be included, breaking `libc++`
`include_next` directives and we can't remove `--gcc-toolchain` when using `libc++`
because we may want to use `libgcc_s` with `libc++`; `--nostdlibinc` lets us retain the
`--gcc-toolchain` flag while keeping it from influencing include paths
```

Granted, I don't think we'll run into a situation like #194634 again for this patch but even so.
