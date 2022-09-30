From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Allow to (un)define _FORTIFY_SOURCE to make ASan works.
Date: Fri, 30 Sep 2022 23:30:32 +0000
Message-ID: <191192.c1264127912@nixpkgs.nixlore.dev>
In-Reply-To: <191192@nixpkgs.nixlore.dev>
References: <191192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191192#issuecomment-1264127912
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neither `export NIX_CFLAGS_COMPILE=-U_FORTIFY_SOURCE` nor `export NIX_CFLAGS_COMPILE_x86_64_apple_darwin=-U_FORTIFY_SOURCE` before `make` is enough.
```
extra flags before to /nix/store/5hrh8fvhzs12xrs627yxmd8j5y25244j-clang-14.0.6/bin/clang:
  -O2
  -D_FORTIFY_SOURCE=2
original flags to /nix/store/5hrh8fvhzs12xrs627yxmd8j5y25244j-clang-14.0.6/bin/clang:
  -Wall
  -Wextra
  -std=c99
  -U_FORTIFY_SOURCE
  -fsanitize=address
  -Werror
extra flags after to /nix/store/5hrh8fvhzs12xrs627yxmd8j5y25244j-clang-14.0.6/bin/clang:
  -U_FORTIFY_SOURCE
  -U_FORTIFY_SOURCE
In file included from <built-in>:372:
<command line>:1:9: error: '_FORTIFY_SOURCE' macro redefined [-Werror,-Wmacro-redefined]
#define _FORTIFY_SOURCE 2
        ^
<built-in>:359:9: note: previous definition is here
#define _FORTIFY_SOURCE 0
        ^
1 error generated.
```
(elided a bit)
