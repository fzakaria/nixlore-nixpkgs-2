From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gi-docgen:_2022.1_=E2=86=92_2022.2?=
Date: Sat, 12 Nov 2022 18:21:28 +0000
Message-ID: <200775.c1312544008@nixpkgs.nixlore.dev>
In-Reply-To: <200775@nixpkgs.nixlore.dev>
References: <200775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200775#issuecomment-1312544008
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review fails on this. tried twice.

```
nix-review pr 200775
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/200775/head:refs/nixpkgs-review/1
$ git worktree add /home/daniel/.cache/nixpkgs-review/pr-200775-1/nixpkgs 9295782ba2588b1e3587f9e1aa8ac273dd4b068d
Preparing worktree (detached HEAD 9295782ba25)
Updating files: 100% (32696/32696), done.
HEAD is now at 9295782ba25 Merge staging-next into staging
$ git merge --no-commit --no-ff fb213161c307649ad2a1987de861ad0a48bcc097
Automatic merge went well; stopped before committing as requested
error: Function called without required argument "kdialog" at /home/daniel/.cache/nixpkgs-review/pr-200775-1/nixpkgs/pkgs/applications/backup/ludusavi/default.nix:16, did you mean "dialog", "gtdialog" or "gtkdialog"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/nci1s3y693yifx3kqg0cd81p8alybnqk-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmppt40734n; }) failed to run, /tmp/tmppt40734n was stored inspection
https://github.com/NixOS/nixpkgs/pull/200775 failed to build
$ git worktree prune
```
