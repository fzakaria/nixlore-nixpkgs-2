From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Tue, 28 Mar 2023 22:58:07 +0000
Message-ID: <211172.c1487709018@nixpkgs.nixlore.dev>
In-Reply-To: <211172@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#issuecomment-1487709018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also if we are going to merge this, can we just squash the history together? Having those 2 revert commits makes the history a bit messy.

I've squashed it into only three commits:

1. Revert the deletion
2. Move into separate files
3. Re-do the deletion

The reason for this is so that people who want the old versions back can `git revert` the last commit (and carry that revert forward in their local tree).  So it is really valuable to have that change isolated as a single commit -- it makes it straightforward for people to re-enable the no-longer-supported versions.

I suppose the first two commits could be fused together.  I think it conveys useful information about what happened here.  I've rewritten the commit message so it doesn't "look like" an obvious revert (see fc8b055249fbd315f09dad6085a64caedfbf9aa0) since I mean no offense toward the people who wrote the commit that I am reverting.

If you still feel strongly about reducing the number of commits I can squash the first two commits together.  Squashing all three would make it obnoxiously difficult for people to bring back the deleted versions; I don't think that's a good idea.
