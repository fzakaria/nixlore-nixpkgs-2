From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Git 2.31.0 maintenance support
Date: Wed, 17 Mar 2021 11:46:07 +0000
Message-ID: <116512.c801017843@nixpkgs.nixlore.dev>
In-Reply-To: <116512@nixpkgs.nixlore.dev>
References: <116512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116512#issuecomment-801017843
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 that's a different issue though, that comment was regarding git-gc blocking the shell instead of forking to the background. I assume you're running into (something like) this:
```
Auto packing the repository in background for optimum performance.
See "git help gc" for manual housekeeping.
error: The last gc run reported the following. Please correct the root cause
and remove $DIR/gc.log.
Automatic cleanup will not be performed until the file is removed.

warning: reflog of 'HEAD' references pruned commits
warning: There are too many unreachable loose objects; run 'git prune' to remove them.
```

Not sure if git-maintenance would solve that as well (it might/should avoid the too many loose objects problem, at least if it packs them more often than the `gc.auto` default, but the unreachable objects count still depend on settings like `gc.pruneExpire`, `gc.worktreePruneExpire`, and `gc.reflogExpireUnreachable`).
