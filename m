From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Wed, 03 Feb 2021 15:40:11 +0000
Message-ID: <111687.c772603141@nixpkgs.nixlore.dev>
In-Reply-To: <111687@nixpkgs.nixlore.dev>
References: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687#issuecomment-772603141
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see an easy way to break the cycle with 4.6.0... The dev package is referenced from lib with the latest update, due to it storing the header locations in the library binary. Changing

```
pkgs/tools/networking/curl/default.nix
93:    ++ lib.optional wolfsslSupport "--with-wolfssl=${wolfssl.dev}"
```

to

```
pkgs/tools/networking/curl/default.nix
93:    ++ lib.optional wolfsslSupport "--with-wolfssl=${wolfssl}"
```

fixes the dev issue with curl.

A less trivial issue I found is that ``--enable-distro`` precludes installation of the ``wolfssl/options.h`` header...
