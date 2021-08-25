From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 1.1.1k -> 1.1.1l
Date: Wed, 25 Aug 2021 19:52:33 +0000
Message-ID: <135611.c905827620@nixpkgs.nixlore.dev>
In-Reply-To: <135611@nixpkgs.nixlore.dev>
References: <135611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135611#issuecomment-905827620
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on macos 10.15:

```
In file included from crypto/rand/rand_unix.c:38:
/nix/store/lb1psypmxdy7gq8j9a0g364lmwq3nkxn-bootstrap-stage0-Libsystem/include/CommonCrypto/CommonRandom.h:35:9: error: unknown type name 'CCCryptorStatus'
typedef CCCryptorStatus CCRNGStatus;
        ^
crypto/rand/rand_unix.c:385:47: error: use of undeclared identifier 'kCCSuccess'
    if (CCRandomGenerateBytes(buf, buflen) == kCCSuccess)
                                              ^
2 errors generated.
make[1]: *** [Makefile:4637: crypto/rand/rand_unix.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-openssl-1.1.1l.drv-0/openssl-1.1.1l'
make: *** [Makefile:174: all] Error 2
```
