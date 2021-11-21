From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdpr: fix build on darwin
Date: Sun, 21 Nov 2021 04:04:04 +0000
Message-ID: <146827.c974751827@nixpkgs.nixlore.dev>
In-Reply-To: <146827@nixpkgs.nixlore.dev>
References: <146827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146827#issuecomment-974751827
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to create/access the git worktree directory.

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-146827-to-release-21.11 origin/release-21.11
cd .worktree/backport-146827-to-release-21.11
git checkout -b backport-146827-to-release-21.11
ancref=$(git merge-base ff4c09703b97def0b4067ea65c8ce9cce8121157 31b38fd938038c63e0623dba0d6a7eccc7bd39ed)
git cherry-pick -x $ancref..31b38fd938038c63e0623dba0d6a7eccc7bd39ed
```
