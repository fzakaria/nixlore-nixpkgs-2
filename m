From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Thu, 29 Jun 2023 11:32:40 +0000
Message-ID: <240329.c1612960399@nixpkgs.nixlore.dev>
In-Reply-To: <240329@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#issuecomment-1612960399
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could soft-reset onto the base of your pull request and create new commits from there.
```console
❯ git merge-base pr/240329 origin/master
3a4e234b072bd69e8901b8ed465be7bb659d1a93
❯ git reset --soft 3a4e234b072bd69e8901b8ed465be7bb659d1a93
❯ git status
On branch pr/240329
You are currently bisecting, started from branch '9e4e0807d214'.
  (use "git bisect reset" to get back to the original branch)

Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   maintainers/maintainer-list.nix
	new file:   pkgs/applications/video/animdl/default.nix
	new file:   pkgs/development/python-modules/anchor-kr/default.nix
	new file:   pkgs/development/python-modules/anitopy/default.nix
	modified:   pkgs/top-level/all-packages.nix
	modified:   pkgs/top-level/python-packages.nix
❯ git restore --staged .
❯ git status
On branch pr/240329
You are currently bisecting, started from branch '9e4e0807d214'.
  (use "git bisect reset" to get back to the original branch)

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   maintainers/maintainer-list.nix
	modified:   pkgs/top-level/all-packages.nix
	modified:   pkgs/top-level/python-packages.nix

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	pkgs/applications/video/animdl/
	pkgs/development/python-modules/anchor-kr/
	pkgs/development/python-modules/anitopy/

no changes added to commit (use "git add" and/or "git commit -a")
```
From here you can `git add -p <path>` to add hunks to your staging area and `git commit` to create a commit out of the selected hunks.

A more advanced alternative would be an interactive rebase, but it is a bit more involved.
