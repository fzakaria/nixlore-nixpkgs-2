From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Sun, 06 Feb 2022 12:39:50 +0000
Message-ID: <157197.c1030824709@nixpkgs.nixlore.dev>
In-Reply-To: <157197@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#issuecomment-1030824709
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your PR should only contain two commits: the commit where you add yourself in the maintainer list, and the commit where you add btdu (with you as maintainer).

But now that you merged master into this branch it's hard.
```commands
# start from clean nixos-unstable
$ git checkout nixos-unstable
# create a new branch
$ git checkout -b foo
# readd yourself in the maintainer list
# commit
$ git add ...; git commit
# reapply the content of this PR
$ curl https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/157197.diff | patch -p1
$ git add ....; git commit -m "btdu: init at 0.3.1"
# now fix your current branch
$ git branch -f btdu HEAD
$ git checkout btdu
$ git push fork --force-with-lease
```

For subsequent updates to the "btdu: init at 0.3.1" please use `git commit --amend` and then `git push fork --force-with-lease`.

All this is not just annoying formal requirements, it helps reverting problematic commits in case of need.
