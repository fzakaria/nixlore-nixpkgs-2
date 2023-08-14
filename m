From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 14 Aug 2023 11:10:09 +0000
Message-ID: <248547.c1677126604@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1677126604
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If upstream changes that block of code that was copy-pasted, are we going to notice and change our copy?  What if they fix an LPE there?

Could we have this patch controlled by an off-by-default flag, build an extra copy `glibc-with-ld-fallback`, and pass `--set-interpreter ${glibc-with-ld-fallback}/bin/ld.so` when `patchelf`ing said video games?  It sounds like this feature is intended for relatively-leaf-like nodes of the package graph.
