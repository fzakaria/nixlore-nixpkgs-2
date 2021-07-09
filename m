From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Fri, 09 Jul 2021 17:38:19 +0000
Message-ID: <129491.c877348823@nixpkgs.nixlore.dev>
In-Reply-To: <129491@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#issuecomment-877348823
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the review-shell thing is all about here, but everything passed dependency rebuild, so I'm going to tick that off the list.

```
$ nixpkgs-review pr 129491
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/129491/head:refs/nixpkgs-review/1
$ git worktree add /home/ciadmin/.cache/nixpkgs-review/pr-129491-2/nixpkgs df0d321258a9b35c36cd9d8688985502d464105f
Preparing worktree (detached HEAD df0d321258a)
Updating files: 100% (26957/26957), done.
HEAD is now at df0d321258a Merge pull request #123765 from hyperfekt/update-bcachefs
$ nix-env --option system x86_64-linux -f /home/ciadmin/.cache/nixpkgs-review/pr-129491-2/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 3fc8ddab5dd5653e9b6cebe78ed84ca87daceea5
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/ciadmin/.cache/nixpkgs-review/pr-129491-2/nixpkgs -qaP --xml --out-path --show-trace --meta
6 packages updated:
cloudcompare digikam digikam flann hugin pcl

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/ciadmin/.cache/nixpkgs-review/pr-129491-2/build.nix
error: builder for '/nix/store/lpnx7yw3d21dk37alsl7xqpgm28dhj63-review-shell.drv' failed with exit code 1;
       last 2 log lines:
       > qtPreHook
       > Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
       For full logs, run 'nix log /nix/store/lpnx7yw3d21dk37alsl7xqpgm28dhj63-review-shell.drv'.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/129491

5 packages built:
cloudcompare digikam flann hugin pcl
```
