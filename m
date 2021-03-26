From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pull request template: cleanup
Date: Fri, 26 Mar 2021 00:09:37 +0000
Message-ID: <117537.c807783365@nixpkgs.nixlore.dev>
In-Reply-To: <117537@nixpkgs.nixlore.dev>
References: <117537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117537#issuecomment-807783365
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've done a few stats on the last 50 PRs:
- 8 of them were not using the PR template (didn't write it down, but I think these were all r-ryantm PRs)
- 11 of them had zero boxes checked, indicating people for whom the box list is just too long to actually care about it
- 31 of them had the path-info box unchecked
- 30 of them had the doc box unchecked

To clarify, this means that over the last 50 PRs:
- None of them had the path-info box checked
- Only one (made by a committer) had the doc box checked

With this in mind, I confirm my thought that these two boxes deserve going into oblivion, even though there would most likely be a point in re-introducing the doc one if we can figure out a way to make it clearer where the documentation lives :)

@Ma27
> And with that reasoning we could also get rid of the "did you run the VM tests"-note since the vast majority of packages here doesn't have VM tests.

I'd actually be all for removing this one too, as it's hard to execute. Actually I'm planning on sending a PR that adds all the VM tests to the relevant packages as passthru.tests and then send a PR to rename this case to be “run passthru.tests”, as this would be a small easily-actionable thing. I'm hoping to keep pruning this list down, maybe by making a tool that just automates these tasks listed there and having a single case be “run $tool” — I don't know yet how exactly.

As for your comment about “It's useful at times”, I 100% agree with it. My issue is that by having too many cases, we end up having none — I know I personally no longer even read them, as there's just so much blurb that's non-actionable or requires heavy time investment in there. And it's probably a problem, because if we had a very small list of things to check I'd probably avoid making some errors (like the day I discovered that the standard had switched from `foo module:` to `nixos/foo:` somewhere in contributing.md)

Maybe it'd make sense to have a longer checklist for “fundamental changes”, that'd be in like `EXTENDED_PR_CHECKLIST.md`, and for which the overall checklist would say something like `- [ ] If your changes touch a core package, verify [the extended PR checklist](...)`?
