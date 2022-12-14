From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Wed, 14 Dec 2022 15:15:25 +0000
Message-ID: <205584.c1351607287@nixpkgs.nixlore.dev>
In-Reply-To: <205584@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#issuecomment-1351607287
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed 14 Dec 2022, Weijia Wang wrote:
> 
> `getipaddr()` returns the local IP address by filtering the result of libuv's `uv_interface_addresses`, and it does work on my machine even in a sandbox. I don't see an easy way to intercept this.

I am just surprised that among the thousands of packages in Nixpkgs we are the first to hit this. Then again, I know next to nothing about macOS.

> And I've now added myself as a maintainer.

Thank you, we do need someone that can take responsibility if things break (or become better) as to the best of my knowledge no other maintainer has access to either Mac hardware or software.

Feedback on the current patch:

1. It still explicitly skips test for Linux. There is no need for this and it should not do this as it makes the Linux port more fragile (consider new network tests being added upstream for example).
2. What are the BLAS test failures? Are they known upstream? x86_64-darwin has tier-1 support upstream and there should be no test failures, so this is serious regardless if it is because of our packaging or an upstream bug. Worst case we can get the PR in good shape for aarch64-darwin first and leave x86_64-darwin for another PR.
3. @NickCao can confirm as they are more experienced than me, but I do not think that disabling flaky tests is the way to go. Rather, note them and again report upstream (preferably fix them of course).
4. Please report the fact that we can not reliably disable the tests that require networking upstream. They really should give users the ability to override them if necessary.
