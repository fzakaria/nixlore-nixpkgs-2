From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: re-enable AVX512 support
Date: Mon, 07 Sep 2020 12:02:34 +0000
Message-ID: <97306.c688280449@nixpkgs.nixlore.dev>
In-Reply-To: <97306@nixpkgs.nixlore.dev>
References: <97306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97306#issuecomment-688280449
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I see. The Xeon Gold 6138 has FMA/AVX512 units but the a lot of smaller models only have a single unit (which were the ones that had a worse performance than just using only AVX2). AVX512 is really a mixed bag. I'll try to run a test in the next days on a Xeon Silver to see how it behaves there.

I will also try benchmarking my MacBook Air, which only has a single unit.
 
> Is it possible to turn off at run-time?

Seems like not on a per-feature bases, but it can be done on a core type basis with the `OPENBLAS_CORETYPE` environment variable, e.g. `OPENBLAS_CORETYPE=Haswell`.
