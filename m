From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_ffmpeg:_ffmpeg=5F5_=E2=86=92_ffmpeg?= =?utf-8?q?=5F6?=
Date: Sun, 24 Sep 2023 10:43:39 +0000
Message-ID: <251494.c1732542627@nixpkgs.nixlore.dev>
In-Reply-To: <251494@nixpkgs.nixlore.dev>
References: <251494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251494#issuecomment-1732542627
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can do another run later today or tomorrow but I'm not quite sure how I would tell nixpkgs-review to build this pr rebase on staging-next.

Like doing this:
```
gh pr checkout 251494
git fetch upstream staging-next
git rebase upstream/staging-next
```
And then trying to build it:
```
nixpkgs-review wip --print-result --extra-nixpkgs-config '{ allowUnfree = false; }' --build-args="--builders = @$builder"
```
just results in:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
   90040cd36a1c..32663cfc6550  master     -> refs/nixpkgs-review/0
warning: fetch normally indicates which branches had a forced update,
but that check has been disabled; to re-enable, use '--show-forced-updates'
flag or run 'git config fetch.showForcedUpdates true'
$ git worktree add /home/janik/.cache/nixpkgs-review/rev-172571d614c3e7d453a9f54a343d3e6f7d0c434d-dirty/nixpkgs 32663cfc6550cde766b490857bbc37b89be10ce8
Preparing worktree (detached HEAD 32663cfc6550)
Updating files: 100% (37263/37263), done.
HEAD is now at 32663cfc6550 Merge pull request #257050 from the-furry-hubofeverything/fix-bbr
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/janik/.cache/nixpkgs-review/rev-172571d614c3e7d453a9f54a343d3e6f7d0c434d-dirty/nixpkgs nixpkgs-overlays=/tmp/tmp_o4tev7b -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
No diff detected, stopping review...
$ git worktree remove -f /home/janik/.cache/nixpkgs-review/rev-172571d614c3e7d453a9f54a343d3e6f7d0c434d-dirty/nixpkgs
```
