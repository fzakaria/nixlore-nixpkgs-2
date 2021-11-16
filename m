From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-13 -> 7.1.0-14
Date: Tue, 16 Nov 2021 20:34:21 +0000
Message-ID: <146297.c970656740@nixpkgs.nixlore.dev>
In-Reply-To: <146297@nixpkgs.nixlore.dev>
References: <146297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146297#issuecomment-970656740
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to create/access the git worktree directory.

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-146297-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-146297-to-staging-21.11
git checkout -b backport-146297-to-staging-21.11
ancref=$(git merge-base 205a9b03c0c47ffe60b1c1a3109a2a584742ed26 a8b8707b96f76fb7c233b37fb60e57ec42eec9cc)
git cherry-pick -x $ancref..a8b8707b96f76fb7c233b37fb60e57ec42eec9cc
```
