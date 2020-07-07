From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypubsub: init at 4.0.3
Date: Tue, 07 Jul 2020 18:51:40 +0000
Message-ID: <92385.c655055532@nixpkgs.nixlore.dev>
In-Reply-To: <92385@nixpkgs.nixlore.dev>
References: <92385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92385#issuecomment-655055532
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. The output of nixpkgs-review is:

```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review rev 37a5f2452b6225b15016e7798c3c484a8b8d22dc"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 16, done.
remote: Counting objects: 100% (14/14), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 8 (delta 6), reused 5 (delta 4), pack-reused 0
Unpacking objects: 100% (8/8), 1.35 KiB | 98.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   2603a6d8bef..3b4e26b4e38  master     -> refs/nixpkgs-review/0
$ git worktree add /home/thiago/.cache/nixpkgs-review/rev-37a5f2452b6225b15016e7798c3c484a8b8d22dc-1/nixpkgs 3b4e26b4e3881ecd3cde77b31818b48b27c55e75
Preparing worktree (detached HEAD 3b4e26b4e38)
HEAD is now at 3b4e26b4e38 Merge pull request #92606 from aanderse/perl-packages/beanstalk-client
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-37a5f2452b6225b15016e7798c3c484a8b8d22dc-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 37a5f2452b6225b15016e7798c3c484a8b8d22dc
Auto-merging pkgs/top-level/python-packages.nix
Auto-merging maintainers/maintainer-list.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-37a5f2452b6225b15016e7798c3c484a8b8d22dc-1/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
python37Packages.pypubsub (init at 4.0.3) python38Packages.pypubsub (init at 4.0.3)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/rev-37a5f2452b6225b15016e7798c3c484a8b8d22dc-1/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
2 packages built:
python37Packages.pypubsub python38Packages.pypubsub

$ nix-shell /home/thiago/.cache/nixpkgs-review/rev-37a5f2452b6225b15016e7798c3c484a8b8d22dc-1/shell.nix
```
