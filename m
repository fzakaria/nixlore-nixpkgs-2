From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Mon, 06 Nov 2023 19:46:03 +0000
Message-ID: <252057.c1796197562@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1796197562
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't fully understand what you're saying, but assuming you want CI to be deterministic based on the HEAD commit (that is, for the same HEAD commit you always get the same CI result), then there's a simple problematic example:

- 1 year ago I made a commit based on the then-latest master commit
- Today I'm creating a PR with that commit
- In order to be deterministic based on that commit, CI will have to use dependencies and checks from 1 year ago. Nothing about the commit changed in the year, so nothing about the CI result should've been able to change

And this is obviously problematic because the checks might be completely different now than they were 1 year ago. And since you can just choose the parent commit anyways, you don't even need to wait for a year. I could create a commit based on any of the >500'000 commits over the last 20 years, and it would have to use CI checks from that point.

So it makes no sense for it to be deterministic based on the HEAD commit, instead you also need some way for the base branch state to influence the CI result. You can use the latest base branch commit (that's what GitHub's `pull_request` does), or you can use a delayed but tested version of the latest base branch commit (that's what the channels do).
