From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Wed, 04 Jan 2023 14:19:51 +0000
Message-ID: <201859.c1370988791@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1370988791
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada, what is your view on this regarding known issues. Are there still (many) known security issues with the Python 2 ActiveState expression?

AFAIK, our current Python 2 derivation should be secure enough, at least looking at the remote exploitable security issues (that it seems to be the biggest kinda of issues). There are a few known DoS issues that I am not sure if they affect Python 2 or if ActiveState fix them (they just released a new version though, so I am going to bump it soon).

There is also the fact that Python 2 uses its own embedded versions of expat and libffi by default, and they're really out-of-date, but this will be fixed by #206642.

I am still in favor of keeping Python 2 as a build-time only dependency and removing most or all `python2` libraries since they're out-of-date. This would still allow software that is not updated anymore to keep building and shouldn't be a security issue as long we never expose the `python2` binary. We could maybe even enforce this by explicitly checking if `python27` is in `propagatedBuildInputs` or something?
