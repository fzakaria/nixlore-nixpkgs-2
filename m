From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.rx: 3.1.0 -> 3.1.1
Date: Sat, 06 Feb 2021 11:35:55 +0000
Message-ID: <112102.r584868739@nixpkgs.nixlore.dev>
In-Reply-To: <112102@nixpkgs.nixlore.dev>
References: <112102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112102#pullrequestreview-584868739
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112102#issuecomment-774458208)
- [ ] all depending packages build
- [x] library tested on x86_64
```bash
...ew/pr-112102/results/python38Packages.rx/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from rx import operators as ops
>>> source = rx.of("Alpha", "Beta", "Gamma", "Delta", "Epsilon")
>>> composed = source.pipe(
...     ops.map(lambda s: len(s)),
...     ops.filter(lambda i: i >= 5)
... )
>>> composed.subscribe(lambda value: print("Received {0}".format(value)))
Received 5
Received 5
Received 5
Received 7
<rx.disposable.disposable.Disposable object at 0x7fe981be3e10>
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
