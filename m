From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfakecloud: build the web ui
Date: Thu, 08 Sep 2022 13:11:46 +0000
Message-ID: <189639.c1240698752@nixpkgs.nixlore.dev>
In-Reply-To: <189639@nixpkgs.nixlore.dev>
References: <189639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189639#issuecomment-1240698752
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Goddamnit, I messed up the rebase. All I wanted was to pull the version update you added. Git is too complicated.

Looks like you did a number on it yes! :)
Let's get that fixed: The easiest is just to shove it away and cherry-pick it back from top of master; keeping the individual commits don't make much sense in your case.

The following commands worked for me after checking out your branch:
```
(create a temporary new branch to make sure we don't lose your work)
$ git branch rm_tmp HEAD
(throw away everything)
$ git reset --hard origin/master
(get your changes back -- the -p lets you select a chunk at a time,
 here we can just take everything so you could skip the -p but it's good practice)
$ git checkout -p rm_tmp pkgs/servers/rmfakecloud
(commit message anew)
$ git commit
(push again to this PR branch)
$ git push -f yourremote yourbranch
(remove temporary old branch)
$ git branch -D rm_tmp
```

In general you want to rebase your branch on top of master, so with your branch checked out `git rebase -i origin/master` will do what you want.
You just somehow did it the other way around, so all the commits that came in master since then got added to your branch, adding lots of people in Cc to this PR. Let's try not to do that too often -- sorry folks, please unsubscribe :(

> On the bright side, the package now has the webui as optional and it depends on the version in the main package!

Thanks!
It looks good, just one question: why did the sed -i become assets.buildGoModule ? changed with the version?

> Yes, I just edit the sha256 to be invalid and then rebuild to get the updated ones for the yarnOfflineCache, there's probably a better way but I'm not smart enough clearly.

That works for me ;)
