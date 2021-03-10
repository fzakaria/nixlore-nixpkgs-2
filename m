From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiling for Windows on Darwin fails at mcfgthreads
Date: Wed, 10 Mar 2021 17:23:02 +0000
Message-ID: <97214.c795773925@nixpkgs.nixlore.dev>
In-Reply-To: <97214@nixpkgs.nixlore.dev>
References: <97214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97214#issuecomment-795773925
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a warning that happens with precompiled headers on macOS.

I deduce from [other reports](https://lists.debian.org/debian-gcc/2012/12/msg00118.html) that `gcc` expects its own text segment to be in the same location when it creates the precompiled header and when it uses it. This is not the case on macOS, due to aggressive ASLR. I think this leads to `gcc` simply ignoring the precompiled header, which is not a problem.

The problem only happens here, because the `mcfgthreads` build system treats all warnings as hard errors. This is what my patch changes.
