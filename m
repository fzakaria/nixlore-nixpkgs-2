From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not install sys-include headers for cross-compilers.
Date: Fri, 17 Mar 2023 14:51:36 +0000
Message-ID: <219811.c1473962730@nixpkgs.nixlore.dev>
In-Reply-To: <219811@nixpkgs.nixlore.dev>
References: <219811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219811#issuecomment-1473962730
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed it's unwrapped:
```
bash-5.2$ dev>which x86_64-unknown-linux-musl-gcc
/nix/store/dskdlhryjxq1bdk8qsmjncc4z7ak79yn-x86_64-unknown-linux-musl-stage-final-gcc-wrapper-13.0.0/bin/x86_64-unknown-linux-musl-gcc

bash-5.2$ dev>which x86_64-unknown-linux-musl-cpp
/nix/store/bsh1kvhm5sia7ps46fyzcgycjfqg1jyi-x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/bin/x86_64-unknown-linux-musl-cpp
```
And preoprocessor is validated against system headers without any extra include paths:
```
configure:3142: x86_64-unknown-linux-musl-cpp  conftest.c
In file included from /nix/store/bsh1kvhm5sia7ps46fyzcgycjfqg1jyi-x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/include/syslimits.h:7,
                 from /nix/store/bsh1kvhm5sia7ps46fyzcgycjfqg1jyi-x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/include/limits.h:34,
                 from conftest.c:10:
/nix/store/bsh1kvhm5sia7ps46fyzcgycjfqg1jyi-x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/include/limits.h:205:75: error: no include path in which to search for limits.h
  205 | #include_next <limits.h>                /* recurse down to the real one */
      |                                                                           ^
configure:3142: $? = 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "libnbcompat"
| #define PACKAGE_TARNAME "libnbcompat"
| #define PACKAGE_VERSION "noversion"
| #define PACKAGE_STRING "libnbcompat noversion"
| #define PACKAGE_BUGREPORT "lib-bug-people@NetBSD.org"
| #define PACKAGE_URL ""
| /* end confdefs.h.  */
| #ifdef __STDC__
| # include <limits.h>
| #else
| # include <assert.h>
| #endif
|                    Syntax error
configure:3172: error: in `/home/slyfox/dev/git/nixpkgs/cvs-export/tools/compat':
configure:3174: error: C preprocessor "x86_64-unknown-linux-musl-cpp" fails sanity check
See `config.log' for more details
```
As a workaround you can try to pass `CPP="$CC -E"`. Ideally we will need to wrap `cpp` as well.

If it's a wider spread breakage we'll need to roll the `sys-include` removal back and try again when more fixes are applied.
