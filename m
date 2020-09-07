From: "udf" <udf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.telethon: Patch find_library call for libssl
Date: Mon, 07 Sep 2020 21:26:06 +0000
Message-ID: <97349.c688515123@nixpkgs.nixlore.dev>
In-Reply-To: <97349@nixpkgs.nixlore.dev>
References: <97349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97349#issuecomment-688515123
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it should work now.

Tested with:
```
[nix-shell:~/github/nixpkgs]$ python
Python 3.8.5 (default, Jul 20 2020, 13:26:22) 
[GCC 9.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import telethon
>>> telethon.crypto.libssl._find_ssl_lib()
<CDLL '/nix/store/ljh2y54hgm198ng3y0wk857rcf5l9dfi-openssl-1.1.1g/lib/libssl.so', handle 1182710 at 0x7fca057a21f0>
>>> 
```
