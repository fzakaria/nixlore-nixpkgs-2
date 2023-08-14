From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 14 Aug 2023 13:07:35 +0000
Message-ID: <248547.c1677283308@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1677283308
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs

> If upstream changes that block of code that was copy-pasted, are we going to notice and change our copy? What if they fix an LPE there?

Yes, I think I fixed that locally similarly to your suggestion above, re-building to check now.

> Could we have this patch controlled by an off-by-default flag, build an extra copy `glibc-with-ld-fallback`, and pass `--set-interpreter ${glibc-with-ld-fallback}/bin/ld.so` when `patchelf`ing said video games? It sounds like this feature is intended for relatively-leaf-like nodes of the package graph.

Sure, a separate `glibc` will solve Steam issues. But doing this to the default `glibc` also allows to cheaply replace `libpulse` with https://github.com/oxij/libcardiacarrest at build-time and then replace back with `libpulse` on per-app basis at runtime, for instance.
