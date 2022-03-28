From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.editorconfig: workaround removal of git://
Date: Mon, 28 Mar 2022 10:30:03 +0000
Message-ID: <166058.c1080477555@nixpkgs.nixlore.dev>
In-Reply-To: <166058@nixpkgs.nixlore.dev>
References: <166058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166058#issuecomment-1080477555
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-166058-to-release-21.11 origin/release-21.11
cd .worktree/backport-166058-to-release-21.11
git checkout -b backport-166058-to-release-21.11
ancref=$(git merge-base 5aa404988981d9c4347e25da5e7aa6301e26810b 3ae9e59e41776520c05836501223671d3586839d)
git cherry-pick -x $ancref..3ae9e59e41776520c05836501223671d3586839d
```
