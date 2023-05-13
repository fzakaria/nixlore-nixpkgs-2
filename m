From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13, gccgo13, gfortran13, gnat13: init at 13.1.0
Date: Sat, 13 May 2023 14:22:22 +0000
Message-ID: <228388.c1546664123@nixpkgs.nixlore.dev>
In-Reply-To: <228388@nixpkgs.nixlore.dev>
References: <228388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228388#issuecomment-1546664123
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it happens because we use `gcc-12`'s `gcc` to build `gcc-13`'s `libgcc` (which relies on new types present in `gcc-13`). The problem is not specific to `gcc-13`, thus this PR should be fine as is.
> 
> To fix cross-builds we should not disable bootstrapping for this case (or should enforce identical compiler version in `$CC`).

Somewhat similar problem happens when we try to cross-compile `pkgsCross.riscv64.gcc11.cc`. There `gcc12` with better warnings fails to built 

```
../../../gcc-11.3.0/libgomp/team.c: In function 'gomp_team_start':
../../../gcc-11.3.0/libgomp/team.c:315:34: error: 'start_data' may be used uninitialized [-Werror=maybe-uninitialized]
  315 |   struct gomp_thread_start_data *start_data;
      |                                  ^~~~~~~~~~
```

While `gcc12` should technically be able to build this kind of setup it's never safe to mix major compiler versions like that (due to used builtins, possible ABI changes, possible language defaults changes). Thus I think we should not disable the bootstrap for case of downgrade either.
