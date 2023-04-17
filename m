From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-calendar: disable unit testing
Date: Mon, 17 Apr 2023 09:26:17 +0000
Message-ID: <226600.c1511004421@nixpkgs.nixlore.dev>
In-Reply-To: <226600@nixpkgs.nixlore.dev>
References: <226600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226600#issuecomment-1511004421
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/build/source/tests/dde-calendar-client-test/../third-party_stub/stub.h:40:11: error: 'uint32_t' was not declared in this scope
   40 |         ((uint32_t*)fn)[0] = 0x58000040 | 9;\
      |           ^~~~~~~~
/build/source/tests/dde-calendar-client-test/../third-party_stub/stub.h:235:13: note: in expansion of macro 'REPLACE_FAR'
  235 |             REPLACE_FAR(this, fn, fn_stub);
      |             ^~~~~~~~~~~
/build/source/tests/dde-calendar-client-test/../third-party_stub/stub.h:19:1: note: 'uint32_t' is defined in header '<cstdint>'; did you forget to '#include <cstdint>'?
   18 | #include <map>
  +++ |+#include <cstdint>
   19 | 
```
The suggested fix looks exactly like https://github.com/linuxdeepin/dde-calendar/commit/f50cae420f35f4384cddf9af4fc072ce2ffad450.
