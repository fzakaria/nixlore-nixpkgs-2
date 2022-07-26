From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JabRef: build from source
Date: Tue, 26 Jul 2022 21:00:47 +0000
Message-ID: <162593.c1195976643@nixpkgs.nixlore.dev>
In-Reply-To: <162593@nixpkgs.nixlore.dev>
References: <162593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162593#issuecomment-1195976643
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-162593-to-release-22.05 origin/release-22.05
cd .worktree/backport-162593-to-release-22.05
git checkout -b backport-162593-to-release-22.05
ancref=$(git merge-base 0b683abff06fe55755ea992ba47f2e787081a30f 2df7e1869949e771d7b989fafdc02e1690053f1b)
git cherry-pick -x $ancref..2df7e1869949e771d7b989fafdc02e1690053f1b
```
