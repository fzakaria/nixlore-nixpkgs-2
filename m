From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix `nixops_unstable` build, #214229
Date: Tue, 07 Mar 2023 22:32:08 +0000
Message-ID: <218474.c1458963115@nixpkgs.nixlore.dev>
In-Reply-To: <218474@nixpkgs.nixlore.dev>
References: <218474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218474#issuecomment-1458963115
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-218474-to-release-22.11 origin/release-22.11
cd .worktree/backport-218474-to-release-22.11
git checkout -b backport-218474-to-release-22.11
ancref=$(git merge-base 9e1d4dff3e91f5e580a8ac992c8902928a075acb b2b2297b14fc284c5aa734cf3a7ca10e5c2e8970)
git cherry-pick -x $ancref..b2b2297b14fc284c5aa734cf3a7ca10e5c2e8970
```
