From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Mon, 11 Oct 2021 10:32:26 +0000
Message-ID: <100057.c939901760@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-939901760
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First you reset to commit, where you have not merged master yet (a8aa52c97fe902f81e4737284f9c1d78449e5f53):

```
git reset --hard a8aa52c97fe902f81e4737284f9c1d78449e5f53
```

Then you need to have latest master:

```
git remote add upstream git@github.com:NixOS/nixpkgs.git # Or use existing upstream origin
git fetch upstream
```

And then you rebase your commits from bede9fcb5698f1b9efe4f9f5f88d819fbb6a8b00 (On which this PR is formed) to latest upstream master:

```
git rebase -i upstream/master
```

Finally

```
git push --force
```
