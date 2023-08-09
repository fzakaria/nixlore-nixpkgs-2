From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 0.17.11 -> 0.18.0 + unmark broken on aarch64-linux
Date: Wed, 09 Aug 2023 22:27:25 +0000
Message-ID: <237495.c1672252086@nixpkgs.nixlore.dev>
In-Reply-To: <237495@nixpkgs.nixlore.dev>
References: <237495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237495#issuecomment-1672252086
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@supermarin 

> Hm, this is broken for me on x86_64-linux

Interesting. I just pushed a 0.18.13 PR https://github.com/NixOS/nixpkgs/pull/248214, which does not change the `broken` attribute and it's definitely not broken for me:

```
$ python
Python 3.11.4 (main, Jun  6 2023, 22:16:46) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import platform
>>> platform.machine()
'x86_64'
>>> import polars
>>> polars.__version__
'0.18.13'
>>> 
```

This morning I was trying 0.18.0 as well and it worked fine, though I think that was from cache. I'm compiling it right now and will let you know if the results are different when it finishes (it takes a while...).
