From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.lapack: re-enabled
Date: Tue, 16 Nov 2021 15:50:51 +0000
Message-ID: <146231.c970407743@nixpkgs.nixlore.dev>
In-Reply-To: <146231@nixpkgs.nixlore.dev>
References: <146231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146231#issuecomment-970407743
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Tue, 16 Nov 2021, Dennis Gosnell wrote:

> Total: 2206
> Failures: 2
> Test suite lapack-test: FAIL
> Test suite logged to: dist/test/lapack-0.3.2-lapack-test.log
> 0 of 1 test suites (0 of 1 test cases) passed.
> 
> @thielema Are you not seeing this failure?

These are numeric tests on randomized data. Instead of testing for 
equality one must test with certain tolerances in order to compensate for 
rounding errors. Unfortunately, it is hard, maybe impossible, to find 
tolerance bounds that are both correct but still meaningful.

Maybe a solution is to only build the tests, but not run them. Or run 
them, but ignore failures. How can this be achieved?
