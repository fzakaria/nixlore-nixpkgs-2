From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php interpreter: bumps
Date: Fri, 06 Jan 2023 09:51:18 +0000
Message-ID: <208928.c1373412076@nixpkgs.nixlore.dev>
In-Reply-To: <208928@nixpkgs.nixlore.dev>
References: <208928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208928#issuecomment-1373412076
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manage to build `php80` fine locally, however... `opcache` on `php81` and `php82` does fail and since it's part of the default package this will break the default `php` package and be a channel blocker.

Both `php81.extensions.opcache` and `php82.extensions.opcache` fails on the following test:
```
=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
GH-9968: Preload crash on non-linked class [tests/gh9968.phpt]
=====================================================================
```

So this may very well be a regression. This is related to the following reported issue: https://github.com/php/php-src/issues/9968 and it was fixed in this PR: https://github.com/php/php-src/pull/9975

It did build for us on php 8.1.13 and 8.2.0... and not on 8.1.14 and 8.2.1. I haven't checked super closely but I'm quite certain that this test case did exist in 8.1.13 and 8.2.0 since it was merged back in November which was before the 8.2.0 release. So something may have broken this test case...?

Either we should try to report it upstream or ignore the tests and "hope for the best" when it comes to `opcache`.
