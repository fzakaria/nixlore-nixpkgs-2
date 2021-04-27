From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 27 Apr 2021 21:35:48 +0000
Message-ID: <117881.c827946863@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-827946863
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It passes on my Intel and AMD boxes as-is. The errors you have there look like potentially BLAS-related to me (Are they the same as the ones you reported previously in your v1.6.0 PR? I seem to recall seeing something like it reported by someone else for Nixpkgs on GitHub). If you want to confirm if they are OpenBLAS issues, could you try the expression I have for v1.6.1? [1] It patches the official binary release and if you see the same issues with it my only guess would be that OpenBLAS has issues (that should be reported upstream) with whatever hardware you are running. [1]: https://git.sr.ht/~ninjin/nixpkgs/commit/ed7861d785aabaa75c3976b37736412d9a95a18c

Yeah, these test failures look very similar to what I was seeing before. I ran the build on an AWS c5.24xlarge instance. It's running NixOS 20.09.3301.42809feaa9f (Nightingale). Am I right to conclude that this is some kind of bug in nixpkgs build of `blas` running on this platform? I'm honestly not sure what else could be going on here.
