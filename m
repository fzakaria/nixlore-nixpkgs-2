From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 25 Dec 2022 14:59:48 +0000
Message-ID: <201859.c1364694395@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1364694395
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However PyPy is kinda messy right now because independent if you're trying to compile PyPy2 or PyPy3 it seems you always need a working Python 2 interpreter. Any fix for this?

No, it must be built with a [python2 interpreter](https://foss.heptapod.net/pypy/pypy/-/issues/3558): we either implement a bootstrap chain like pypy2 (binary) -> pypy2 -> pypy3 or drop it.

At the time PyPy claimed to be 4.8 times faster than CPython 3.7, but since then CPython 3.11 got about [1.6 times](https://www.phoronix.com/review/python-311-benchmarks/4) faster than 3.8. Factoring the incompatibilities and lack of features, PyPy does not look that great.

It would be useful as a maintained python2 interpreter, but unless they port rpython to python3 it's pointless.
Also, the only package I see depending on `pypy` is `cvs2svn`, which is unnmantained too.
