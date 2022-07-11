From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.wand: run tests
Date: Mon, 11 Jul 2022 13:13:57 +0000
Message-ID: <175677.c1180394731@nixpkgs.nixlore.dev>
In-Reply-To: <175677@nixpkgs.nixlore.dev>
References: <175677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175677#issuecomment-1180394731
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ping @pborzenkov

Hi @dotlambda
Sorry it took me so long, just had a bit of free time to take a look at this PR.

So indeed it's a problem in the `Wand` itself that just happens to trigger on Darwin arm64.

`Image.depth(depth)` method has incorrect `cdef` and, thus, uses some random data from stack when called from Python and corrupts memory. This is the PR that fixes the issue: https://github.com/emcconville/wand/pull/577
Both tests fail because of this problem.

Surprisingly, there is also an issue with `encipher`/`decipher`, as both `encihper` and `decipher` call `C`'s `Decipher` method. But looks like they are completely symmetrical and still work fine. Anyway, here is the PR that fixes this as well: https://github.com/emcconville/wand/pull/578

You can pull the fixes as patches until the new release is available.
