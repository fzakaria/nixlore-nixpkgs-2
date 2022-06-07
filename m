From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling Python2 `greenlet` fails for Raspberry Pi
Date: Tue, 07 Jun 2022 19:03:27 +0000
Message-ID: <166053.c1149054848@nixpkgs.nixlore.dev>
In-Reply-To: <166053@nixpkgs.nixlore.dev>
References: <166053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166053#issuecomment-1149054848
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we support python2 much anymore (upstream also hasn't for a while).

That is correct. Python2 is EOL for quite some time now and we only keep it around to avoid breaking a few packages that have not been updated yet.
Usually PyPy is suggested as an alternative, but `greenlet` is not supported on PyPy and PyPy itself is not supported in RasPi..
Probably best to wait for `klipper`'s Python3 migration to be finished. Looking at the open PRs this seems to be an active topic.

Edit: There is a PyPy-Snap for Raspbian and greenlets are built into PyPy, so you actually might succeed on PyPy2 when removing greenlets from the build inputs.
