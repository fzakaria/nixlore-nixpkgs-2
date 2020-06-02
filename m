From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeself: add which to nativeBuildInputs
Date: Tue, 02 Jun 2020 08:10:51 +0000
Message-ID: <89343.c637369950@nixpkgs.nixlore.dev>
In-Reply-To: <89343@nixpkgs.nixlore.dev>
References: <89343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89343#issuecomment-637369950
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is something only required for tests, it should be part of `checkInputs`.

But: this seems to build for me on current master, even without this PR.
It complains about `which` not available, but the tests still succeed.

I assume that failure on Hydra was caused by something else - further up in the logs, there's the following:

> Not enough space left in /build (2600707200 KB) to decompress ./makeself-test.run (1 KB)
> Use --nodiskspace option to skip this check and proceed anyway
> Consider setting TMPDIR to a directory with more free space.
> testQuiet:20:Failed

This seems to be a faulty comparison? 2600707200 clearly is greater than 1…

Digging further, there's also the following:

> tail: invalid number of lines: '+'
> 
> gzip: stdin: unexpected end of file

I wonder if more is crashing here, but the test suite doesn't properly exit…
