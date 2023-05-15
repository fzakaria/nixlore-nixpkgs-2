From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: patch to fix MAP_32BIT crashes, e.g. Haskell
Date: Mon, 15 May 2023 21:52:42 +0000
Message-ID: <231393.c1548644963@nixpkgs.nixlore.dev>
In-Reply-To: <231393@nixpkgs.nixlore.dev>
References: <231393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231393#issuecomment-1548644963
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-231393-to-release-22.11 origin/release-22.11
cd .worktree/backport-231393-to-release-22.11
git checkout -b backport-231393-to-release-22.11
ancref=$(git merge-base 0cb867999eec4085e1c9ca61c09b72261fa63bb4 17d26e4c7fc1ab8697d63523daf2d2742f432d2a)
git cherry-pick -x $ancref..17d26e4c7fc1ab8697d63523daf2d2742f432d2a
```
