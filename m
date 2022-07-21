From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: only run install check
Date: Thu, 21 Jul 2022 18:12:35 +0000
Message-ID: <180879.c1191790881@nixpkgs.nixlore.dev>
In-Reply-To: <180879@nixpkgs.nixlore.dev>
References: <180879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180879#issuecomment-1191790881
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Also hurts a lot since the test suite isn't thread safe, so I have to run it on a single core to avoid flakiness.
> > 
> > 
> > I run bison tests on `-j16` and with a [shuffle](https://savannah.gnu.org/bugs/index.php?62100) 2-3 times a day every day. I never saw any flakes on bison. Looking at CPU usage they are visibly parallel in both `checkPhase` and `installCheck`. Do you have an example build log for parallel failures?
> > Given that the tests take a lot more time that the build itself another option would be to move to `doCheck = false;` by default and use `passthru.tests = { check = bison.override { doCheck = true; }; };`.
> 
> It was `435: glr.cc %union { float fval; int ival; }; ok` which failed twice in a row for me. I can't seem to reproduce it even with 128 threads. but it seemed to always pass if I did `cores 1`. It could also be that I was doing a large number of other jobs at the time (e.g. ~40 jobs, 32 cores each), so there may have been other issues

Looking at individual processes `bison` uses up to 4GB RAM per test (quite a bit). Could it be it OOMed for you?
