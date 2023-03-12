From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: 2.41.0 -> 2.42.0, split outputs, other cleanups
Date: Sun, 12 Mar 2023 17:42:42 +0000
Message-ID: <220461.r1336061329@nixpkgs.nixlore.dev>
In-Reply-To: <220461@nixpkgs.nixlore.dev>
References: <220461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220461#pullrequestreview-1336061329
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but get a "packages blacklisted" message from nixpkgs-review - not sure what that means. Binary runs ok.
```
~/github/nixpkgs]$ nixpkgs-review pr 220461
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/220461/head:refs/nixpkgs-review/1
remote: Enumerating objects: 49, done.
remote: Counting objects: 100% (44/44), done.
remote: Compressing objects: 100% (26/26), done.
remote: Total 49 (delta 27), reused 23 (delta 18), pack-reused 5
Unpacking objects: 100% (49/49), 58.10 KiB | 1008.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   eba41c94b37..bee1e79b38e  master     -> refs/nixpkgs-review/0
$ git worktree add /home/ers/.cache/nixpkgs-review/pr-220461-1/nixpkgs bee1e79b38e34fd474c7e3d5411f2d0e6f573f83
Preparing worktree (detached HEAD bee1e79b38e)
Updating files: 100% (33914/33914), done.
HEAD is now at bee1e79b38e Merge pull request #220721 from r-ryantm/auto-update/chaos
$ git merge --no-commit --no-ff 24d2e1f8e3dad35998edfa8a732a7f552f5c0a1c
Auto-merging nixos/modules/services/monitoring/prometheus/default.nix
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/ers/.cache/nixpkgs-review/pr-220461-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/220461

2 packages blacklisted:
nixos-install-tools tests.nixos-functions.nixos-test

1 package built:
prometheus

error: build log of '/nix/store/crhwgcbkq06aq3hg4xradhwgwysijcz2-nixos-install-tools-23.05pre-git.drv' is not available
error: build log of '/nix/store/25cwdcj9q6458krs39iaq52zmw4qpg7l-nixos-install-tools-23.05pre-git' is not available
error: build log of '/nix/store/zz0ihrsxkiknrbnhfz17xhmdf0wmggv4-nixos-system-nixos-test.drv' is not available
error: build log of '/nix/store/r5kppa98rirxgs2487li9i4la1h7lbng-nixos-system-nixos-test' is not available
```
```
[nix-shell:~/.cache/nixpkgs-review/pr-220461-1]$ results/prometheus/bin/prometheus --help
usage: prometheus [<flags>]

The Prometheus monitoring server

Flags:
  -h, --help                     Show context-sensitive help (also try --help-long and --help-man)
...
```

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
