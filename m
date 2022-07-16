From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: only run install check
Date: Sat, 16 Jul 2022 07:38:52 +0000
Message-ID: <180879.c1186109739@nixpkgs.nixlore.dev>
In-Reply-To: <180879@nixpkgs.nixlore.dev>
References: <180879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180879#issuecomment-1186109739
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also hurts a lot since the test suite isn't thread safe, so I have to run it on a single core to avoid flakiness.

I run bison tests on `-j16` and with a [shuffle](https://savannah.gnu.org/bugs/index.php?62100) 2-3 times a day every day. I never saw any flakes on bison. Looking at CPU usage they are visibly parallel in both `checkPhase` and `installCheck`. Do you have an example build log for parallel failures?

Given that the tests take a lot more time that the build itself another option would be to move to `doCheck = false;` by default and use `passthru.tests = { check = bison.override { doCheck = true; }; };`.
