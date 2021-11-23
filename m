From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixops: fix dependencies
Date: Tue, 23 Nov 2021 17:57:32 +0000
Message-ID: <147049.c976943146@nixpkgs.nixlore.dev>
In-Reply-To: <147049@nixpkgs.nixlore.dev>
References: <147049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147049#issuecomment-976943146
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to create/access the git worktree directory.

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-147049-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-147049-to-staging-21.11
git checkout -b backport-147049-to-staging-21.11
ancref=$(git merge-base 40d43349e66e87b1009cc945e42acd90892f5306 192bbb938c50917e8a411ab0a73cba893dac0dbc)
git cherry-pick -x $ancref..192bbb938c50917e8a411ab0a73cba893dac0dbc
```
