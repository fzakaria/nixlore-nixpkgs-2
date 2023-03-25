From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Sat, 25 Mar 2023 05:14:56 +0000
Message-ID: <220515.c1483727584@nixpkgs.nixlore.dev>
In-Reply-To: <220515@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#issuecomment-1483727584
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this branch also contains merge commits, rebasing will be especially annoying (you'd want to delete the merge commits and everything related to them) and the individual commits aren't really meaningfully separated anyway, so the following approach might be easier:
> 
> 
> 
> You make your branch point to the nixpkgs commit you last merged, but keep your changes in the working directory.
> 
> This can be done with `git reset be059644bfdb41fd479e77fb6609cf34882ea577`, `git reset @~1^2` (“go one commit back, then take the second parent”),  or maybe `git reset upstream/master` (if you have nixos/nixpkgs configured as a remote with the name upstream and didn't fetch since you merged the nixpkgs master branch into your branch). Then you commit your changes in the appropiate order.
> 
> 
> 
> ```shell
> 
> git reset @~1^2
> 
> git add maintainers/maintainer-list.nix
> 
> git commit -m "maintainers: add jasonodoom"
> 
> git add pkgs/top-level/all-packages.nix pkgs/applications/misc/shavee/default.nix 
> 
> git commit -m "shavee: init at 0.5.1"   
> 
> ```
> 
>    


Sorry just seeing this. Yes I've made lots of silly mistakes with this PR. Unfortunately, in regards to intial commit message and practices when creating the PR these were not detailed in the docs. I'll push an update later this weekend.
