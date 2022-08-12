From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.2.3 -> 1.2.4
Date: Fri, 12 Aug 2022 09:05:41 +0000
Message-ID: <185731.c1212893561@nixpkgs.nixlore.dev>
In-Reply-To: <185731@nixpkgs.nixlore.dev>
References: <185731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185731#issuecomment-1212893561
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weird, nix-review bails out for me:
```
~/src/nixpkgs nix-review pr 185731
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/185731/head:refs/nixpkgs-review/1
$ git worktree add /home/lass/.cache/nixpkgs-review/pr-185731-4/nixpkgs 9ddba5de012bcd4d19c6ce4bde78beb041b3852c
Preparing worktree (detached HEAD 9ddba5de012)
Updating files: 100% (31358/31358), done.
HEAD is now at 9ddba5de012 Merge pull request #186069 from trofi/update-systemd
$ git merge --no-commit --no-ff e3d4450eff5e6a7044311fbd3d7e162b2d68289c
Automatic merge went well; stopped before committing as requested
error: Function called without required argument "testVersion" at /home/lass/.cache/nixpkgs-review/pr-185731-4/nixpkgs/pkgs/applications/networking/browsers/offpunk/default.nix:9
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/bis3j9pq03045xiaj1hq1pb5p9nh407p-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpls5dn674; }) failed to run, /tmp/tmpls5dn674 was stored inspection
https://github.com/NixOS/nixpkgs/pull/185731 failed to build
$ git worktree prune
```
