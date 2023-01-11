From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Wed, 11 Jan 2023 23:40:42 +0000
Message-ID: <210112.c1379622862@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379622862
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not quite the correct explanation, glibc itself does the abort and the application cannot stop it from happening in any way.

Thanks, fixed

> I just provided that example as an easy trigger within nixpkgs.

You provided the same example I did -- `libtcl` (via `expect`).  Is there another?  Asynchronous thread cancellation is generally considered to be a language misfeature -- Java deprecated it 20 years ago and Rust won't let you do it without `unsafe`.

> I don't think adding the extra output is a bad solution,

I have an implementation of that and am testing it now.

> but it will then require a hack to GCC

I don't believe so.  The `gcc.libgcc` output becomes a dependency of `glibc`, which makes it a dependency of everything that could need it for `pthread_cancel()`.
