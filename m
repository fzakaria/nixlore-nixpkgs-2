From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: 0.10.0 -> 0.10.1
Date: Sat, 26 Dec 2020 21:53:44 +0000
Message-ID: <107644.c751399853@nixpkgs.nixlore.dev>
In-Reply-To: <107644@nixpkgs.nixlore.dev>
References: <107644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107644#issuecomment-751399853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107644` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libstrophe
```
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_stdio.h:57:39: note: expanded from macro 'snprintf'
  __builtin___snprintf_chk (str, len, 0, __darwin_obsz(str), __VA_ARGS__)
                                      ^
tests/test_rand.c:37:5: note: to match this '('
./src/snprintf.h:23:23: note: expanded from macro 'xmpp_snprintf'
#define xmpp_snprintf snprintf
                      ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_stdio.h:57:28: note: expanded from macro 'snprintf'
  __builtin___snprintf_chk (str, len, 0, __darwin_obsz(str), __VA_ARGS__)
                           ^
tests/test_rand.c:37:5: error: conflicting types for '__builtin___snprintf_chk'
int xmpp_snprintf(char *str, size_t count, const char *fmt, ...)
    ^
./src/snprintf.h:23:23: note: expanded from macro 'xmpp_snprintf'
#define xmpp_snprintf snprintf
                      ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_stdio.h:57:3: note: expanded from macro 'snprintf'
  __builtin___snprintf_chk (str, len, 0, __darwin_obsz(str), __VA_ARGS__)
  ^
tests/test_rand.c:37:5: note: '__builtin___snprintf_chk' is a builtin with type 'int (char *, unsigned long, int, unsigned long, const char *, ...)'
./src/snprintf.h:23:23: note: expanded from macro 'xmpp_snprintf'
#define xmpp_snprintf snprintf
                      ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_stdio.h:57:3: note: expanded from macro 'snprintf'
  __builtin___snprintf_chk (str, len, 0, __darwin_obsz(str), __VA_ARGS__)
  ^
tests/test_rand.c:37:5: error: definition of builtin function '__builtin___snprintf_chk'
int xmpp_snprintf(char *str, size_t count, const char *fmt, ...)
    ^
./src/snprintf.h:23:23: note: expanded from macro 'xmpp_snprintf'
#define xmpp_snprintf snprintf
                      ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_stdio.h:57:3: note: expanded from macro 'snprintf'
  __builtin___snprintf_chk (str, len, 0, __darwin_obsz(str), __VA_ARGS__)
  ^
tests/test_rand.c:41:11: error: use of undeclared identifier 'fmt'
    (void)fmt;
          ^
5 errors generated.
make[1]: *** [Makefile:1832: tests/test_rand-test_rand.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libstrophe-0.10.1.drv-0/source'
make: *** [Makefile:2654: check-am] Error 2
```
