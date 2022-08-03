From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "fetching arbitrary (maybe dangling) commits may be a security risk"
Date: Wed, 03 Aug 2022 11:21:30 +0000
Message-ID: <178410.c1203815898@nixpkgs.nixlore.dev>
In-Reply-To: <178410@nixpkgs.nixlore.dev>
References: <178410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178410#issuecomment-1203815898
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I found a *reason* why git would want to prohibit this, but it isn't related to security.

If you `git push --force origin mybranch:mybranch` a branch, the commit that `origin/mybranch` used to point to is still available in the `origin` repository -- at least until the next `git gc` happens.

If people are allowed to fetch commits by their hash even when those commits are unreachable, a force-push like this would put those commits at risk of being garbage collected.  But nobody would notice the breakage until (potentially) much later, when a `git gc` happened, and by then it will be too late to recover the lost commit.  But since users are forced to mention a commit from which their desired ref is reachable, they will notice the breakage *immediately*.  Most important of all, they will notice while there is probably still time to rescue the now-gc-able commit.

I think this is the reason.

If nobody else can come up with a security-related explanation I'm going to submit a PR to remove the word "security" in `fetchgit/default.nix`.
