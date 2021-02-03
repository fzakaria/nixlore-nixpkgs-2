From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Wed, 03 Feb 2021 17:14:13 +0000
Message-ID: <111687.c772673601@nixpkgs.nixlore.dev>
In-Reply-To: <111687@nixpkgs.nixlore.dev>
References: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687#issuecomment-772673601
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logic appears to be here:

https://github.com/wolfSSL/wolfssl/blob/master/wolfssl/include.am#L28

```
# For distro build don't install options.h.
# It depends on the architecture and conflicts with Multi-Arch.
if BUILD_DISTRO
noinst_HEADERS+=         wolfssl/options.h
else
nobase_include_HEADERS+= wolfssl/options.h
endif
```

I've checked the nixpkgs wolfssl build carefully, and the header is definitely generated, it's just not installed with ``--enable-distro``. I'm out of my depth here as to how to correctly handle this for nixos...
