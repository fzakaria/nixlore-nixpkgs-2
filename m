From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] htmldoc: fix darwin build
Date: Wed, 06 Jul 2022 15:41:04 +0000
Message-ID: <178725.c1176377704@nixpkgs.nixlore.dev>
In-Reply-To: <178725@nixpkgs.nixlore.dev>
References: <178725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178725#issuecomment-1176377704
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, htmldoc is broken on x86_64-darwin:

```
       > Compiling string.c...
       > Compiling tls.c...
       > In file included from tls.c:42:
       > ./tls-darwin.c:955:7: error: use of undeclared identifier 'kTLSProtocol13'
       >       kTLSProtocol13
       >       ^
       > 1 error generated.
       > make[1]: *** [../Makedefs:89: tls.o] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-htmldoc-1.9.16.drv-0/source/htmldoc'
       > make: *** [Makefile:31: all] Error 1

```

It seems to be related to macOS SDK version, 10.13 is required.
