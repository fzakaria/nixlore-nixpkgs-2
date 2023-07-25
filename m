From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2: 0.15.0 -> 0.17.0
Date: Tue, 25 Jul 2023 17:10:51 +0000
Message-ID: <236613.c1650221542@nixpkgs.nixlore.dev>
In-Reply-To: <236613@nixpkgs.nixlore.dev>
References: <236613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236613#issuecomment-1650221542
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires curl 8.2.0:
```
checking for explicit_bzero... yes
checking for explicit_memset... no
make[2]: Leaving directory '/build/curl-8.1.2/lib'
make[1]: *** [Makefile:1507: all] Error 2
make[1]: Leaving directory '/build/curl-8.1.2/lib'
make: *** [Makefile:1267: all-recursive] Error 1
error: builder for '/nix/store/msj8l0hwqzav248nypk32q0ilj8b7hb1-curl-8.1.2.drv' failed with exit code 2;
       last 10 log lines:
       > vquic/curl_ngtcp2.c:36:10: fatal error: ngtcp2/ngtcp2_crypto_openssl.h: No such file or directory
       >    36 | #include <ngtcp2/ngtcp2_crypto_openssl.h>
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:3274: vquic/libcurl_la-curl_ngtcp2.lo] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[2]: Leaving directory '/build/curl-8.1.2/lib'
       > make[1]: *** [Makefile:1507: all] Error 2
       > make[1]: Leaving directory '/build/curl-8.1.2/lib'
       > make: *** [Makefile:1267: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/msj8l0hwqzav248nypk32q0ilj8b7hb1-curl-8.1.2.drv'.

```
