From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pull request template: cleanup
Date: Sat, 27 Mar 2021 20:37:51 +0000
Message-ID: <117537.c808799236@nixpkgs.nixlore.dev>
In-Reply-To: <117537@nixpkgs.nixlore.dev>
References: <117537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117537#issuecomment-808799236
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I've done a few stats on the last 50 PRs:

Wow, first of all, thanks a lot for this analysis!

> I'd actually be all for removing this one too, as it's hard to execute. Actually I'm planning on sending a PR that adds all the VM tests to the relevant packages as passthru.tests and then send a PR to rename this case to be “run passthru.tests”

This is a great idea, especially since a few package/module names are ambiguous. (See for instance `tests.loki` for `grafana-loki` vs. `pkgs.loki`).

> Maybe it'd make sense to have a longer checklist for “fundamental changes”, that'd be in like EXTENDED_PR_CHECKLIST.md, and for which the overall checklist would say something like - [ ] If your changes touch a core package, verify [the extended PR checklist](...)?

After thinking about this, I came to the conclusion that the main issue is the - well - suboptimal appeareance of the template in the textbox, i.e. you see an unformatted wall of text and thus tend to miss things.

As you suggested, it may be a good idea to use multiple templates. Maybe GitHub supports that just as it's the case for issues (haven't checked, but take a look at `.github/ISSUE_TEMPLATE/*.md`). Then we could use

* Trivial Package Update
* Module Change
* "Both" (well, just can't think of a better name)
* Core (or invasive? or mass rebuild? idk) change
* Doc
* Other

This is probably too much, but I hope this makes my idea clear. Then we could only set change-specific items to the list (even though not all of them have to apply).

Another random thought I just had: do we really need those "built on platform x/y/z" now that ofborg takes care of that? Well, at least for free packages IIRC.
