From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: 1.3.23 -> 1.4.7
Date: Mon, 12 Apr 2021 18:09:04 +0000
Message-ID: <119232.c818018568@nixpkgs.nixlore.dev>
In-Reply-To: <119232@nixpkgs.nixlore.dev>
References: <119232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119232#issuecomment-818018568
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see, thank you for the explanation! Should I locally rebase onto staging and force push in order to remove all other commits from this PR?

Best practice is to do the following:
```console
$ git fetch origin
$ git rebase "$(git merge-base origin/master origin/staging)"
# resolve conflicts
$ git push -f <your remote> <your branch>
```
By rebasing onto a common merge base between staging and master you avoid pushing unrelated commits into your branch which github will then include in the PR and ping a lot of people which is nasty. You can then change the base of your PR.
