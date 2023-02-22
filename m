From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Linux kernel updates 2023-02-22
Date: Wed, 22 Feb 2023 22:29:51 +0000
Message-ID: <217699.c1440902614@nixpkgs.nixlore.dev>
In-Reply-To: <217699@nixpkgs.nixlore.dev>
References: <217699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217699#issuecomment-1440902614
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-217699-to-release-22.11 origin/release-22.11
cd .worktree/backport-217699-to-release-22.11
git checkout -b backport-217699-to-release-22.11
ancref=$(git merge-base bd1ec260fb26e99186e4f9981eea870819c3ea63 d90e4cfc0485d2f734250232740eea381de9a5ce)
git cherry-pick -x $ancref..d90e4cfc0485d2f734250232740eea381de9a5ce
```
