From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.21.1 -> 4.22.0
Date: Tue, 23 Nov 2021 17:51:19 +0000
Message-ID: <147087.c976933890@nixpkgs.nixlore.dev>
In-Reply-To: <147087@nixpkgs.nixlore.dev>
References: <147087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147087#issuecomment-976933890
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to create/access the git worktree directory.

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-147087-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-147087-to-staging-21.11
git checkout -b backport-147087-to-staging-21.11
ancref=$(git merge-base 57be0c5d9650a5c3970439ba7a1f4a017cd98cc0 fff44a9c1a1c7fa5c103ea9535dec71ed622f305)
git cherry-pick -x $ancref..fff44a9c1a1c7fa5c103ea9535dec71ed622f305
```
