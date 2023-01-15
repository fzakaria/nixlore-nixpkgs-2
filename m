From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: copy libgcc_s.so from .lib output if it exists
Date: Sun, 15 Jan 2023 22:22:40 +0000
Message-ID: <209055.c1383268877@nixpkgs.nixlore.dev>
In-Reply-To: <209055@nixpkgs.nixlore.dev>
References: <209055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209055#issuecomment-1383268877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even rebase against `staging` keeps `gmp-with-cxx` crashing, which makes some sense given it mixes in unexpected `libstdc++`. Need to explore a bit more.

The way `gcc` deals with `libstdc++` is a big headache.  For #209870 I build the first copy of `gcc` using a c-only (no `c++`) copy of `gmp`.

Long term, once we have control of the `gcc` bootstrap process again I would like build `libstdc++` separately from `gcc`.  I think that will put us in control of the decisions that are causing these issues.  Right now we sort of just have to accept whatever `gcc`'s `Makefile` feels like doing, and I suspect in a few cases it's not doing the right thing (or at least not doing what's right for nixpkgs' needs).
