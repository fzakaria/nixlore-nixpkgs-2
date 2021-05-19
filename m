From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 19 May 2021 03:49:24 +0000
Message-ID: <122687.c843724571@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-843724571
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @DavHau Any suggestions about how to fix the failing the parallel tests on Darwin? I'm a bit stuck TBH.

Sorry, I do not have a darwin machine. If you think it's becaue of the workers, maybe just disable parallel testing and see if it helps? Just remove the pytest flags `"-n" "$NIX_BUILD_CORES"`.

>I cannot reproduce the error (#122687 (comment)) in a nix-shell, and the nix-build takes around 10 minutes to run before even starting the tests, so it's tricky to debug.

I see you set `export SKLEARN_BUILD_PARALLEL=1`, but that just disables parallel building and probably doesn't help with the testing issue. It just slows down the build. I'd propose to revert that.

As you already mentioned, scikit-learn building and testing is really slow and annoying to debug. Therefore if parallel building/testing causes problems on a particular platform, I'd propose to only disable parallelism on that platform.
