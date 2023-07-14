From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.6 -> 2.4.7
Date: Fri, 14 Jul 2023 05:15:23 +0000
Message-ID: <167071.c1635284932@nixpkgs.nixlore.dev>
In-Reply-To: <167071@nixpkgs.nixlore.dev>
References: <167071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167071#issuecomment-1635284932
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[when cross-compiling]

> is present in branches before [6becbd3](https://github.com/NixOS/nixpkgs/commit/6becbd39707fbf8306b35af1828893eec0d03646) When `help2man` call is still present we call `libtoolize` with wrong `bash` interpreter: `host` one instead of `build`

It's very suspicious that I never encountered this.  My laptop and routers are now 100% cross-compiled, and have been at-least-mostly-cross-compiled for quite some time.   Since the code in question is over six months old, and not part of the current release, I'll just take your word for it.

> If there is no immediate reason to patch `libtoolize`

There is: it's explained in the comment above in the code that does the patching.  There's a reference to the `libtool` commit that made it necessary.

> it might be worth tweaking shebang mangling

Write a PR -- it might look easier than it really is, and that's the only way to find out.
