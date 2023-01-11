From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] polychromatic: 0.7.3 -> 0.8.0
Date: Wed, 11 Jan 2023 22:44:50 +0000
Message-ID: <206347.c1379579089@nixpkgs.nixlore.dev>
In-Reply-To: <206347@nixpkgs.nixlore.dev>
References: <206347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206347#issuecomment-1379579089
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming you only want the changes in this commit: [d8e9915](https://github.com/NixOS/nixpkgs/pull/206347/commits/d8e991582820b7f324345b8faed49e415eb6d228)

You can simply do the following. Be sure to double-check what your remotes are called first (use `git remote -v` to check):

```
# check out the latest upstream commit of the `master` branch again
# (assuming your remote for NixOS/nixpkgs is called `upstream`)
git fetch && git checkout upstream/master

# delete and re-create your local `master` branch with the same contents of NixOS/nixpkgs master branch.
# don't worry - this won't delete the contents of your commits
git branch -D master && git checkout -b master

# Set the remote branch of your local branch that you'll push to
# to the `master` branch on jrgiacone/nixpkgs.
# (assuming your remote for jrgiacone/nixpkgs is called `origin`)
git branch --set-upstream-to=origin/master master

# Cherry pick the only commit you want on the PR
git cherry-pick d8e991582820b7f324345b8faed49e415eb6d228

# Force-push your changes in order to rewrite the history of your PR to only include that one commit
# (assuming your remote for jrgiacone/nixpkgs is called `origin`)
git push -f -u origin master
```
