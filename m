From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.5.3 -> 2021.5.4
Date: Sun, 16 May 2021 04:23:39 +0000
Message-ID: <123056.c841764161@nixpkgs.nixlore.dev>
In-Reply-To: <123056@nixpkgs.nixlore.dev>
References: <123056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123056#issuecomment-841764161
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could scroll back more, if you didn't use nixpkgs-review to build, but instead just used `nix-build -A home-assistant`. You can even check out pull requests using a simple git alias:
```
[alias]
	cpr="!f() { git fetch origin refs/pull/$1/head && git checkout FETCH_HEAD; }; f"
```
```
❯ git cpr 123056
From https://github.com/NixOS/nixpkgs
 * branch                    refs/pull/123056/head -> FETCH_HEAD
Auto packing the repository in background for optimum performance.
See "git help gc" for manual housekeeping.
warning: The last gc run reported the following. Please correct the root cause
and remove /home/hexa/git/nixos/master/.git/worktrees/release-20.09/gc.log.
Automatic cleanup will not be performed until the file is removed.

warning: There are too many unreachable loose objects; run 'git prune' to remove them.

Updating files: 100% (21113/21113), done.
Note: switching to 'FETCH_HEAD'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

HEAD is now at bdabf32fdd0 home-assistant: print full variables on test error
```
