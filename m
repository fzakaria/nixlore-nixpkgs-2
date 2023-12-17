From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.history-service: init at 0.4
Date: Sun, 17 Dec 2023 23:40:30 +0000
Message-ID: <261031.c1859325483@nixpkgs.nixlore.dev>
In-Reply-To: <261031@nixpkgs.nixlore.dev>
References: <261031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261031#issuecomment-1859325483
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be flaky yeah. [That test](https://gitlab.com/ubports/development/core/history-service/-/blob/d31262e143cf307b91ad64ed89dc7bc306c8deb0/tests/daemon/DaemonTest.cpp#L586-593), along with afew other ones, uses QSignalSpy, which seem abit finnicky to use 100% reliably. [QSignalSpy tests also frequently fail on upstream CI](https://ci.ubports.com/job/UBportsCore/job/history-service/job/main/26/execution/node/48/log/) (grep for `FAIL!`), the solution there is to just wait for the next run...

Unfortunately, I would really prefer to have some tests enabled on this package. Figuring out the issue with the broken schema generation was really hard before I started running the test suite, and running it seems even more important now that we use a custom schema generation script. I'll try to check if we can disable them without losing the tests for the schemas.
