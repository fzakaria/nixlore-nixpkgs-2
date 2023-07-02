From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: disable failing test
Date: Sun, 02 Jul 2023 13:08:44 +0000
Message-ID: <240720.c1616655523@nixpkgs.nixlore.dev>
In-Reply-To: <240720@nixpkgs.nixlore.dev>
References: <240720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240720#issuecomment-1616655523
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-240720-to-release-22.11 origin/release-22.11
cd .worktree/backport-240720-to-release-22.11
git checkout -b backport-240720-to-release-22.11
ancref=$(git merge-base a276bde2a6d4877c71e1126c8de441dd404a9b3b 04ae8fffa73f05a25e14ff5ca4f0e51958bfe0a1)
git cherry-pick -x $ancref..04ae8fffa73f05a25e14ff5ca4f0e51958bfe0a1
```
