From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 17:24:42 +0000
Message-ID: <259039.c1749349178@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1749349178
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No opinion on this PR specifically, but:

> The amount of eyeballs on glibc doesn't trade off particularly well against its complexity and codebase quality.

I'd like to support that point in general.

I [found an integer overflow vulnerability](https://sourceware.org/bugzilla/show_bug.cgi?id=24027) in `realloc()`, one of the most-used functions in glibc, caused by an incorrectly hand-unrolled loop.

It took me less than 5 minutes to find this, simply by searching for `unsigned int` after fixing multiple other, more benign integer overflows in glibc (linked): `Ctrl`+`F`, `unsigned int`, `⏎``⏎``⏎``⏎``⏎`.

Quoting:

> This bug originates in `tcmalloc2` from http://malloc.de/, from which glibc's current malloc implementation was taken, and tcmalloc2 also continues to have this issue.
> I expect that all malloc implementations in the wild that are based on `tcmalloc2` have this problem.

From this I conclude that nobody has ever reviewed this code.

I don't know if it's better in musl.
