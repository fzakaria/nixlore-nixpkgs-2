From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages_14.openmp: unbreak
Date: Fri, 25 Mar 2022 04:44:16 +0000
Message-ID: <163868.c1078650368@nixpkgs.nixlore.dev>
In-Reply-To: <163868@nixpkgs.nixlore.dev>
References: <163868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163868#issuecomment-1078650368
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtzWill Did you just remove parts of the patch that already were applied, or what?

That's what it ended up being, yes, I think.  Not how I went about it but yes, applied and seemed safe to drop bits that were already applied (since seemed you were upstreaming things).  The rest still seem useful, and seem to be needed (and doing what they seem intended to).

Bummer about the patches rebase'd and maybe lost from around the branch-off.  These things happen, but ugh sorry.  How do you want to handle this, then? (don't suppose you have a super high `git reflog` limit and they're still sticking around in there? *hopeful face*)

What we have here (openmp) doesn't seem super broken (bits all end up in expected places, compared to openmp13 -- includes are almost entirely the same, etc.), but I haven't checked the produced cmake bits all work (esp across multiple outputs).  Haven't sorted what a good test might be, since our in-tree users are Darwin or a clangStdenv (so can't just point nixpkgs-review at it or something :)).

The other bits (the other subprojects) I/we might need (or really appreciate at the least) some help with.  Can you take a look?  Or is there a way to check things work as expected?

---

BTW I've done a hopefully-not-too-rough attempt at packaging up MLIR and flang over here: https://github.com/NixOS/nixpkgs/pull/163878 .  I noticed your github has a gnu installdirs for MLIR (5ad96992ef909e6b99d8c693a285f06c9fc645fe), is any of that needed? To fix libraries being installed in the wrong location, I addressed it same as in another patch (but I don't see that in your commit).  Well anyway, this can be discussed over in that PR if you have time/are interested :smile:.
