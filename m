From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.3 -> 0.10.1
Date: Sat, 26 Dec 2020 21:55:58 +0000
Message-ID: <107643.c751400004@nixpkgs.nixlore.dev>
In-Reply-To: <107643@nixpkgs.nixlore.dev>
References: <107643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107643#issuecomment-751400004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107643` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- libmesode
- profanity
```
#define xmpp_vsnprintf vsnprintf
                       ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_stdio.h:75:40: note: expanded from macro 'vsnprintf'
  __builtin___vsnprintf_chk (str, len, 0, __darwin_obsz(str), format, ap)
                                       ^
In file included from src/auth.c:21:
src/common.h:287:5: error: expected ')'
src/snprintf.h:29:24: note: expanded from macro 'xmpp_vsnprintf'
#define xmpp_vsnprintf vsnprintf
                       ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_stdio.h:75:40: note: expanded from macro 'vsnprintf'
  __builtin___vsnprintf_chk (str, len, 0, __darwin_obsz(str), format, ap)
                                       ^
src/common.h:287:5: note: to match this '('
src/snprintf.h:29:24: note: expanded from macro 'xmpp_vsnprintf'
#define xmpp_vsnprintf vsnprintf
                       ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_stdio.h:75:29: note: expanded from macro 'vsnprintf'
  __builtin___vsnprintf_chk (str, len, 0, __darwin_obsz(str), format, ap)
                            ^
In file included from src/auth.c:21:
src/common.h:287:5: error: conflicting types for '__builtin___vsnprintf_chk'
int xmpp_vsnprintf (char *str, size_t count, const char *fmt, va_list arg);
    ^
src/snprintf.h:29:24: note: expanded from macro 'xmpp_vsnprintf'
#define xmpp_vsnprintf vsnprintf
                       ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_stdio.h:75:3: note: expanded from macro 'vsnprintf'
  __builtin___vsnprintf_chk (str, len, 0, __darwin_obsz(str), format, ap)
  ^
src/common.h:287:5: note: '__builtin___vsnprintf_chk' is a builtin with type 'int (char *, unsigned long, int, unsigned long, const char *, struct __va_list_tag *)'
src/snprintf.h:29:24: note: expanded from macro 'xmpp_vsnprintf'
#define xmpp_vsnprintf vsnprintf
                       ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_stdio.h:75:3: note: expanded from macro 'vsnprintf'
  __builtin___vsnprintf_chk (str, len, 0, __darwin_obsz(str), format, ap)
  ^
6 errors generated.
make: *** [Makefile:1275: src/libmesode_la-auth.lo] Error 1
```
