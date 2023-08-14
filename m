From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 5.0.0 -> 5.1.1
Date: Mon, 14 Aug 2023 01:30:39 +0000
Message-ID: <249007.c1676544954@nixpkgs.nixlore.dev>
In-Reply-To: <249007@nixpkgs.nixlore.dev>
References: <249007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249007#issuecomment-1676544954
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixpkgs-review` command fails (output below). Not sure if this is due to the fact that I've cloned nixpkgs with `--depth=1`.

```
~/nixpkgs
❯ nixpkgs-review pr https://github.com/NixOS/nixpkgs/pull/249007
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/249007/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 * [new ref]             refs/pull/249007/head -> refs/nixpkgs-review/1
$ git worktree add /home/nbe/.cache/nixpkgs-review/pr-249007/nixpkgs a1fa57b4ba546ef8869237ae1341f393cb9b5806
Preparing worktree (detached HEAD a1fa57b4b)
Updating files: 100% (36631/36631), done.
HEAD is now at a1fa57b4b Merge pull request #248987 from r-ryantm/auto-update/numix-icon-theme-circle
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/nbe/.cache/nixpkgs-review/pr-249007/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff abb3b6330eb95609ff3f765e911ebb87892fb55a
fatal: refusing to merge unrelated histories
https://github.com/NixOS/nixpkgs/pull/249007 failed to build
$ git worktree prune
```
