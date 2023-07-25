From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun-baseline: init at 0.7.0
Date: Tue, 25 Jul 2023 19:46:20 +0000
Message-ID: <203379.c1650435407@nixpkgs.nixlore.dev>
In-Reply-To: <203379@nixpkgs.nixlore.dev>
References: <203379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203379#issuecomment-1650435407
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me perhaps that in the future, the Bun derivation should instead be setup to produce a baseline and non-baseline derivation, since the build process for the two might be very comparable.

I'm  saying that bun (the existing derivation) and bun-baseline (this derivation) would both build the exact same codebase. Currently neither of them build anything, they just download and install a prebuilt binary executable. The reason for bun-baseline to exist, is so that bun can run on earlier x86-64 CPUs, since the most recent compiled version would be using a set of features that older CPUs would not support.

Having two distinct derivations seems a bit overkill to me, when in reality it's (more or less) a matter of building bun with zig normally, or with the CPU model specified as `baseline`.  To be clear, I have not looked into the bun-baseline project to see if there are any additional patches applied to it, but given that the `bun` upstream codebase already has checks for this baseline compilation, I would expect not.

Since the author does not appear to wish to continue with this PR if it requires building from source (understandable, it IS a bit more work), someone else would have to put in the time to do this.

@SuperSandro2000 given the above, would it not make a bit more sense rewriting the current expression for the bun derivation, such that it first and foremost builds from source (it currently doesn't), and secondly also adds a bun-baseline derivation that overrides the builds flags for `zig build` in this process?
