From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Run git-init with --initial-branch=master
Date: Wed, 17 Feb 2021 14:22:44 +0000
Message-ID: <113313.c780589516@nixpkgs.nixlore.dev>
In-Reply-To: <113313@nixpkgs.nixlore.dev>
References: <113313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113313#issuecomment-780589516
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use master anyway because it was the previous default and this way we can be sure nothing else in the ecosystem breaks.

I thought about that too but given that Git will AFAIK switch to `main` as new default and using `master` is now controversial it seemed better to switch to `main` right away (before anyone complains that we're explicitly using `master`).

And again: "[AFAIK] the initial branch name doesn't really matter anyway and since we're not relying on / hardcoding `master` we can simply switch to `main`". From the code the only difference should be in the console output (doesn't affect the hash!) if `branchName` is set to `master` or `main` (the console output is `Switched to a new branch '...'` vs. `Already on '...'`).

`nix-prefetch-git` will always switch to a branch and the only trace of the initial branch name will be in `.git/logs/HEAD` [1] and even if `leaveDotGit=true` all reflogs will be deleted by the `make_deterministic_repo` function. So I'm pretty certain that the initial branch name cannot have any effect on the output-hash (and I tested multiple cases).

That being said the current Git default branch name is still `master` and I'm not sure if it's already official that the new name will be `main` (like on GitHub). So we could indeed use `master` for now.

Anyway, I don't care about `master` vs. `main` [0] but I'd like to have a quick vote (not sure if that'll work but I don't have a better idea :o) on this so that we can hopefully reach some rough consensus.

[0]: Git's `master` branch is fine for me because there is no "slave" branch, etc. So Git's switch to another name seems like a bad/unnecessary idea but I'd like to leave that decision to people that are affected by this (so basically I see myself as neutral on this matter - but regarding this PR I'm for `main` because of GitHub's and Git's decisions).
[1]: Example (`refs/heads/XXX123456789XXX` will be deleted in this case during git-checkout):
```console
$ git init --initial-branch=XXX123456789XXX test
Initialized empty Git repository in /tmp/test/.git/
$ cd test
$ git remote add origin https://git.kernel.org/pub/scm/network/wireless/iwd.git
$ git fetch origin
[...]
$ grep -R XXX123456789XXX
.git/HEAD:ref: refs/heads/XXX123456789XXX
$ git checkout -b test 1.9
Switched to a new branch 'test'
$ grep -R XXX123456789XXX
.git/logs/HEAD:0000000000000000000000000000000000000000 aa3dc1b95348dea177e9d8c2c3063b29e20fe2e9 Michael Weiss <dev.primeos@gmail.com> 1613571661 +0100	checkout: moving from XXX123456789XXX to test
```
