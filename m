From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cvxopt: 1.2.7 -> 1.3.0
Date: Fri, 18 Mar 2022 21:07:45 +0000
Message-ID: <163422.r914868102@nixpkgs.nixlore.dev>
In-Reply-To: <163422@nixpkgs.nixlore.dev>
References: <163422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163422#pullrequestreview-914868102
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is very very weird, but I am consistently seeing a Sage test failure when running nixpkgs-review on this PR. I ran the tests thrice, and they all had the same output:
```
sage -t --long --random-seed=178720523405477608526734346105809929923 /nix/store/kiislglblr2q1ycrnzaj3fxw84wfjawv-sage-src-9.5/src/sage/interfaces/expect.py
**********************************************************************
File "/nix/store/kiislglblr2q1ycrnzaj3fxw84wfjawv-sage-src-9.5/src/sage/interfaces/expect.py", line 915, in sage.interfaces.expect.Expect._eval_line
Failed example:
    singular.interrupt()
Expected:
    True
Got:
    False
**********************************************************************
File "/nix/store/kiislglblr2q1ycrnzaj3fxw84wfjawv-sage-src-9.5/src/sage/interfaces/expect.py", line 921, in sage.interfaces.expect.Expect._eval_line
Failed example:
    singular('2+3')
Expected:
    Singular crashed -- automatically restarting.
    5
Got:
    5
**********************************************************************
1 item had failures:
   2 of  16 in sage.interfaces.expect.Expect._eval_line
    [102 tests, 2 failures, 23.85 s]
```
Running the tests on nixpkgs master results in no such error, so please don't merge this for the time being.
