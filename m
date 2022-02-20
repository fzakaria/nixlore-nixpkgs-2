From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile_3_0: 3.0.7 -> 3.0.8
Date: Sun, 20 Feb 2022 08:59:54 +0000
Message-ID: <160051.c1046193028@nixpkgs.nixlore.dev>
In-Reply-To: <160051@nixpkgs.nixlore.dev>
References: <160051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160051#issuecomment-1046193028
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To understand the issue mechanically you can check at the lines in `./configure` that are supposed to detect type sizes: `configure:54594: checking size of size_t`:

```shell
ac_fn_c_compute_int () { # binary search of "sizeof (size_t)" against the value ...
...
if ac_fn_c_compute_int "$LINENO" "(long int) (sizeof (size_t))" "ac_cv_sizeof_size_t"        "$ac_includes_default"; ...
else ac_cv_sizeof_size_t=0; fi
```

Here configure script tries to compile various `.c` files trying to guess size of type. Unfortunately `-flto` flag seems to be broken on darwin for that toolchain. That's worth investigating in more detail. `config.log` should contain exact `.c` file contents to run in standalone environment.

This also means that `guile`'s automatic `-flto` detection is too simple: `AC_COMPILE_IFELSE([AC_LANG_SOURCE([int foo;])],, [LTO_CFLAGS=])`. I think it needs to be `AC_LINK_IFELSE` to make sure linker can do things.
