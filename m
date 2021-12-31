From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_17-bin: add support for aarch64-darwin
Date: Fri, 31 Dec 2021 05:30:18 +0000
Message-ID: <152840.c1003274827@nixpkgs.nixlore.dev>
In-Reply-To: <152840@nixpkgs.nixlore.dev>
References: <152840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152840#issuecomment-1003274827
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu 30 Dec 2021, Samuel Ainsworth wrote:
> 
> Sure, I'd be happy to add myself as a maintainer if you'd like!

Well, you have stuck around testing things out and patching for at least a year. I think you seem like a worthy candidate to handle macOS, no? =)

> > You will need to disable *individual* failing tests by patching them out for macOS – as we have done in the past for Linux [1]. Make sure to reference the upstream issue in the patch(es) so that other maintainers can more easily determine when the patches can safely be removed. Disabling the entire test suite is needlessly risky given the number of Julia-related failures we have seen on macOS in particular.
> 
> This is not impossible, though it is quite onerous as the number of failing tests is non-trivial. I'll take a stab and see what I can come up with.

Yeah, I know it *really* is not fun most of the time and hunting down these issues is about 90% of the time I spend packaging Julia. But as packagers we have to be good citizens and ensure that our end-users get the correct results when running Julia code or we are doing them a disservice by including broken software – a reasonable way to try to accomplish this is to pass the test suite. Likewise, when repackaging Julia we must ensure that end-users do not get the impression that Julia itself is unstable or we risk painting the upstream project in a bad light (this is one of the reasons why repackaging Julia is somewhat frowned upon in the community as several operating systems have repackaged Julia *really* poorly in the past). Lastly, there are really two kinds of bugs: those caused by our environment (Nix) and those that are upstream. For the former, it is our duty as packagers to produce patches for them. For the latter, we *must* report them and confirm that they are indeed upstream bugs as to be good citizens (while also of course determining that it is not our own environment that is causing them).

On the note of bugs, after writing the previous paragraph I spotted that aarch64-darwin is considered to have Tier 3 support by the upstream: “Tier 3: Julia may or may not build. If it does, it is unlikely to pass tests. Binaries may be available in some cases. When they are, they should be considered experimental. Ongoing support is dependent on community efforts.” Could @7c6f434c or someone else that is more senior than I in the Nixpkgs community weigh in on whether this is something that we flag to our end-users? References to how other packages have done this would be welcome. My current intuition tells we that it should probably be marked as broken until the upstream gets into a workable state.

> > Lastly, would it be possible to add macOS support for julia_16-bin to the PR as well? It feels odd if we would support macOS for Stable, but not the LTS.
> 
> I'd be happy to take a stab at aarch64-darwin support for julia_16-bin as well. In the spirit of keeping PRs small, would you mind if we did that in a separate PR though?

Just saw that aarch64-darwin is not supported for v1.6.x, so scratch that request. You are right, aarch64-darwin should absolutely be a separate PR.
