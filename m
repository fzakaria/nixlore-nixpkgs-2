From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.8.0 -> 3.8.1
Date: Thu, 10 Aug 2023 08:44:12 +0000
Message-ID: <247704.c1672810322@nixpkgs.nixlore.dev>
In-Reply-To: <247704@nixpkgs.nixlore.dev>
References: <247704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247704#issuecomment-1672810322
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this release renamed `GNUTLS_NO_EXTENSIONS` enum:

> ** libgnutls: %GNUTLS_NO_EXTENSIONS has been renamed to %GNUTLS_NO_DEFAULT_EXTENSIONS.

 and broke `openconnect` in `staging`:

```
error: builder for '/nix/store/iypwb7495y37zn0g50cbkx1p6rch6jrp-openconnect-9.12.drv' failed with exit code 2;
       last 10 log lines:
       > gnutls-dtls.c: In function 'start_dtls_handshake':
       > gnutls-dtls.c:413:84: error: 'GNUTLS_NO_EXTENSIONS' undeclared (first use in this function); did you mean 'GNUTLS_EXT_NONE'?
       >   413 |         err = gnutls_init(&dtls_ssl, GNUTLS_CLIENT|GNUTLS_DATAGRAM|GNUTLS_NONBLOCK|GNUTLS_NO_EXTENSIONS);
       >       |                                                                                    ^~~~~~~~~~~~~~~~~~~~
       >       |                                                                                    GNUTLS_EXT_NONE
       > gnutls-dtls.c:413:84: note: each undeclared identifier is reported only once for each function it appears in
       > make[1]: *** [Makefile:1442: libopenconnect_la-gnutls-dtls.lo] Error 1 shuffle=3602025659
       > make[1]: *** Waiting for unfinished jobs....
       > make[1]: Leaving directory '/build/openconnect-9.12'
       > make: *** [Makefile:922: all] Error 2 shuffle=3602025659
       For full logs, run 'nix log /nix/store/iypwb7495y37zn0g50cbkx1p6rch6jrp-openconnect-9.12.drv'.
```
