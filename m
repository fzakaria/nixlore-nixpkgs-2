From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scalapack: add darwin support
Date: Fri, 12 Aug 2022 09:10:53 +0000
Message-ID: <186209.c1212898127@nixpkgs.nixlore.dev>
In-Reply-To: <186209@nixpkgs.nixlore.dev>
References: <186209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186209#issuecomment-1212898127
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Latest push skips tests on x86 darwin.

From my experience, it is not a good idea to skip broken tests in `scalapack` (or to skip them all together). Sure, it builds fine if you disable the broken tests, but the functions that these disabled tests cover are probably dysfunctional in the given setting.
Your final program that uses `scalapack` and that makes use of the broken function will most likely crash (in my experience).
