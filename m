From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sanic: 21.3.4 -> 21.9.1, sanic-routing: 0.6.2 -> 0.7.2
Date: Fri, 05 Nov 2021 00:31:04 +0000
Message-ID: <144672.c961536728@nixpkgs.nixlore.dev>
In-Reply-To: <144672@nixpkgs.nixlore.dev>
References: <144672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144672#issuecomment-961536728
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `sanic` fails the test `test_no_exceptions_when_cancel_pending_request` on macos 10.15 with:
>
> ```
> obj = <Process name='Process-1' parent=68540 initial>
> file = <_io.BytesIO object at 0x112e7e400>, protocol = None
> 
>     def dump(obj, file, protocol=None):
>         '''Replacement for pickle.dump() using ForkingPickler.'''
> >       ForkingPickler(file, protocol).dump(obj)
> E       AttributeError: Can't pickle local object 'test_no_exceptions_when_cancel_pending_request.<locals>.ping'
> ```
>
> which looks awfully similar to the problems in [sanic-org/sanic#1774](https://github.com/sanic-org/sanic/issues/1774)

At least for me many other sanic tests fails on macOS, so I don't think it is worth to trying to make it work.

It already doesn't work currently.
