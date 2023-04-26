From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: Fix isl 0.20 on riscv due to out of date config.guess
Date: Wed, 26 Apr 2023 10:36:58 +0000
Message-ID: <227383.c1523198797@nixpkgs.nixlore.dev>
In-Reply-To: <227383@nixpkgs.nixlore.dev>
References: <227383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227383#issuecomment-1523198797
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's about the impact on the "length" of our linux stdenv bootstrapping.

Oh now I see what you mean.  `libisl` is used very early in the bootstrap, and now it has `autoconf` as a dependency, which in turn has all sorts of dependencies.

Wow I didn't even think of that.

I'll measure the impact tomorrow.

Three alternatives:
- vendor a patch containing the result of running `autoreconf`
- upgrade to `isl_0_24` (is there a reason why our `gcc` is held back at `0.20`?)
- upgrade to `isl_0_24` if `isRiscV`
