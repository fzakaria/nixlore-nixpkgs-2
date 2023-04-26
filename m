From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: Fix isl 0.20 on riscv due to out of date config.guess
Date: Wed, 26 Apr 2023 10:46:12 +0000
Message-ID: <227383.c1523209837@nixpkgs.nixlore.dev>
In-Reply-To: <227383@nixpkgs.nixlore.dev>
References: <227383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227383#issuecomment-1523209837
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this could get ugly.  `autoconf` needs `gettext`, which takes an eternity to compile (serial build process, one core used at most).

Before this PR nothing needs autoconf until we get to `gawk` (i.e. building our own, not the one from the bootstrapFiles) or `glibc`'s special `python3` -- both of those are after `xgcc`, but `isl` is before.

So this would add a completely new copy of: `autoconf`, `libtool`, `automake`, `gettext`, `m4`, `zlib`, and `texinfo`.



> A simple option might be to add the dependency optionally, only on platforms where it might be needed. (or at least exclude platforms where we care about bootstrap speed)

Yeah I think that's the way to go.
