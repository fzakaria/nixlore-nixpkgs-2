From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: fix failing patch downloads.
Date: Wed, 18 Aug 2021 05:27:47 +0000
Message-ID: <134354.c900822531@nixpkgs.nixlore.dev>
In-Reply-To: <134354@nixpkgs.nixlore.dev>
References: <134354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134354#issuecomment-900822531
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-134354-to-release-21.05 origin/release-21.05
cd .worktree/backport-134354-to-release-21.05
git checkout -b backport-134354-to-release-21.05
ancref=$(git merge-base 040a90e19bd27d5817a3bb4aeb31b9ad7ce40b0b c7cf494518899cd4c2cc4ebab7f9d9c563f47fa2)
git cherry-pick -x $ancref..c7cf494518899cd4c2cc4ebab7f9d9c563f47fa2
```
