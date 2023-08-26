From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Sat, 26 Aug 2023 12:13:54 +0000
Message-ID: <246244.c1694328158@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1694328158
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://clang.llvm.org/docs/UsersManual.html#gcc-extensions-not-implemented-yet

> clang does not support `__builtin_va_arg_pack`/`__builtin_va_arg_pack_len`.

Having tested this, it's actually #219421 that's the culprit. The build fails in a similar way if the cc-wrapper makes no attempt to alter `_FORTIFY_SOURCE`.

Suggest we disable the fortify-headers for musl/clang until we figure out how best to selectively omit the `sprintf`/`snprintf` hardening that causes the problem.
