From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mocket: Resolve test failures
Date: Wed, 15 Feb 2023 19:22:19 +0000
Message-ID: <216511.c1431894441@nixpkgs.nixlore.dev>
In-Reply-To: <216511@nixpkgs.nixlore.dev>
References: <216511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216511#issuecomment-1431894441
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests also fail on x86_64-linux for me (even with the sandbox disabled).
At this point I think it might actually be due to changes to `asyncio.get_event_loop()`, evident in this warning:
```
tests/main/test_http_aiohttp.py::AioHttpEntryTestCase::test_http_session
  /build/mocket-3.10.9/tests/main/test_http_aiohttp.py:35: DeprecationWarning: There is no current event loop
    loop = asyncio.get_event_loop()
```
(printed a couple of times)

That would mean it's simply an upstream Python 3.11 compatibility issue.
Running nixpkgs-review reveals similar failures in reverse dependencies of mocket.
