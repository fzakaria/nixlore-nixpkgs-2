From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Fri, 24 Mar 2023 16:49:07 +0000
Message-ID: <220515.c1483110386@nixpkgs.nixlore.dev>
In-Reply-To: <220515@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#issuecomment-1483110386
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this branch also contains merge commits, rebasing will be especially annoying (you'd want to delete the merge commits and everything related to them) and the individual commits aren't really meaningfully separated anyway, so the following approach might be easier:

You make your branch point to the nixpkgs commit you last merged, but keep your changes in the working directory.
This can be done with `git reset be059644bfdb41fd479e77fb6609cf34882ea577`, `git reset @~1^2` (“go one commit back, then take the second parent”),  or maybe `git reset upstream/master` (if you have nixos/nixpkgs configured as a remote with the name upstream and didn't fetch since you merged the nixpkgs master branch into your branch). Then you commit your changes in the appropiate order.

```shell
git reset @~1^2
git add maintainers/maintainer-list.nix
git commit -m "maintainers: add jasonodoom"
git add pkgs/top-level/all-packages.nix pkgs/applications/misc/shavee/default.nix 
git commit -m "shavee: init at 0.5.1"   
```
