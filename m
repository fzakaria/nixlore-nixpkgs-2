From: "braunse" <braunse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: refactor to avoid python2 dependency
Date: Wed, 28 Oct 2020 22:26:34 +0000
Message-ID: <101978.c718244245@nixpkgs.nixlore.dev>
In-Reply-To: <101978@nixpkgs.nixlore.dev>
References: <101978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101978#issuecomment-718244245
X-GitHub-Login: braunse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm.... Here's what happens for me, on Debian if that matters:

```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 101978"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/101978/head:refs/nixpkgs-review/1
remote: Enumerating objects: 10, done.
remote: Counting objects: 100% (10/10), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 10 (delta 5), reused 7 (delta 5), pack-reused 0
Unpacking objects: 100% (10/10), 3.20 KiB | 252.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   0dc7ad6f1fc..4a64cdd39ba  master                -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/101978/head -> refs/nixpkgs-review/1
$ git worktree add /home/seb/.cache/nixpkgs-review/pr-101978/nixpkgs 4a64cdd39ba5efc692205df8f15bc0924c5e0bf1
Preparing worktree (detached HEAD 4a64cdd39ba)
Updating files: 100% (23067/23067), done.
HEAD is now at 4a64cdd39ba Merge pull request #101952 from mweinelt/p10k
$ nix-env -f /home/seb/.cache/nixpkgs-review/pr-101978/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit aa8525a8ec73d832b0f7b2f1a0f0fe0d670c2f0d
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/seb/.cache/nixpkgs-review/pr-101978/nixpkgs -qaP --xml --out-path --show-trace --meta
6 packages updated:
aria2 persepolis python3.7-aria2p python3.8-aria2p uget uget-integrator

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/seb/.cache/nixpkgs-review/pr-101978/build.nix
[6 built, 482 copied (1316.6 MiB), 293.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/101978
6 packages built:
aria persepolis python37Packages.aria2p python38Packages.aria2p uget uget-integrator
```
