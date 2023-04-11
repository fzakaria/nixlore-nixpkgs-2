From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: deunify clang/gcc treatment of -isystem
Date: Tue, 11 Apr 2023 17:07:37 +0000
Message-ID: <225220.c1503789222@nixpkgs.nixlore.dev>
In-Reply-To: <225220@nixpkgs.nixlore.dev>
References: <225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225220#issuecomment-1503789222
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `git rebase --onto staging HEAD~4 --interactive`

BTW thanks for telling me about this trick earlier.  I figured out how to do it without manually counting commits (I often rebase 100+-long branches):

```
git-rebase-from-to() {
  echo "rebasing from $1 to $2"
  git rebase --onto $2 $(git merge-base $1 HEAD) HEAD
}
```

and then you can do things like

```
$ git-rebase-from-to origin/master origin/staging
rebasing from origin/master to origin/staging
...
```
