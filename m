From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphone: Cleanup dependencies
Date: Thu, 05 May 2022 12:03:34 +0000
Message-ID: <171368.c1118469067@nixpkgs.nixlore.dev>
In-Reply-To: <171368@nixpkgs.nixlore.dev>
References: <171368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171368#issuecomment-1118469067
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we lose any consistency checks by dropping tests?

I'm not sure what you mean by "consistency checks", but the `ENABLE_UNIT_TESTS` flag only adds the `tester` subdirectory to the compilation target. Meaning a `tester` executable is compiled, but otherwise doesn't affect the behaviour of the rest of the codebase. (This holds for all applicable projects: `liblinphone`, `belcard`, `lime`, and `mediastreamer2`)

I've seen e.g. some Python derivations run tests when evaluated, and I see value in having tests run when building a package to catch packaging issues, but right now those test executables are not run, and so are just bloat. Maybe I could look into hooking them into the derivation, but I know a considerable part of our test suites are impure (they connect to a hosted SIP test server).

So apart from compilation errors within the tests code (that would now not be included), I'd say "no": we are not losing any consistency checks.
