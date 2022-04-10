From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sun, 10 Apr 2022 02:31:29 +0000
Message-ID: <168083.c1094162165@nixpkgs.nixlore.dev>
In-Reply-To: <168083@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#issuecomment-1094162165
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not confident that Python itself expects to be called `ppc64` and that having `ppc64` in the wheel name isn't just an unfortunate mistake which should be adapted for elsewhere.

That's why I checked the behavior on Debian, which is definitely the distribution with the best support for ppc64le.  **Debian puts ppc64le in the wheel name**.  See the `pip debug --verbose` lines in the first comment and the commit message -- those were executed using the plain-vanilla debian bullseye packages on a powerpc64le machine.  If this is an unfortunate mistake, Debian has been making the same mistake too for quite a long time now.

> Can you double check with upstream for guidance?

Frankly I wouldn't know who's in charge of that in order to ask, or how to ask.  Do you know?

They'll probably look at me strangely and ask what this weird "nix" stuff is all about and tell me to just run `./configure` without any options or environment variables, like everybody else does.

I'm not a python developer, I just really like qutebrowser.

> Like I said in the previous issue, I think the right solution might be to just not build manylinux wheels by default.

Unfortunately PyQt5 has needed a manylinux wheel since February: #163589
