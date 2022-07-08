From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool,libtool_1_5: don't fix libtool
Date: Fri, 08 Jul 2022 10:30:52 +0000
Message-ID: <180018.c1178827261@nixpkgs.nixlore.dev>
In-Reply-To: <180018@nixpkgs.nixlore.dev>
References: <180018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180018#issuecomment-1178827261
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I overlooked the case of `libtool_1_5`, but I don't think it's worth addressing.

Happily, libtool 1.5 is actually too old to have the `/usr/bin/file` impurity -- at least on mips.  That was introduced in [5f7f7d9615bf650cf99d581a33b3e18357f79951](https://git.savannah.gnu.org/cgit/libtool.git/commit/?id=5f7f7d9615bf650cf99d581a33b3e18357f79951), around libtool 2.4.2-ish in 2013.

Older versions of libtool like libtool-1.5 don't try to be clever and detect the linker flags; they just let the linker decide.  This is exactly what we want.  Since nixpkgs builds a separate linker binary for each target instead of trying to share a linker for multiple targets, our linkers always have enough information to make the correct choice.

So, retroactively,

> we good to go?

We good. :)
