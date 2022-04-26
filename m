From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sov: init at 0.63
Date: Tue, 26 Apr 2022 18:36:05 +0000
Message-ID: <170459.c1110125935@nixpkgs.nixlore.dev>
In-Reply-To: <170459@nixpkgs.nixlore.dev>
References: <170459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170459#issuecomment-1110125935
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 170459"`
```shell
[xxx@xxx:~/projects/nixpkgs]$ NIX_PATH="nixpkgs=./" nix-shell -p nixpkgs-review --run "nixpkgs-review pr 170459"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/170459/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 + 8d43c4ad900...ab35e3e6139 refs/pull/170459/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/xxx/.cache/nixpkgs-review/pr-170459-1/nixpkgs 1c99518c6f804c0d23ff82a20904768f18512909
Preparing worktree (detached HEAD 1c99518c6f8)
Updating files: 100% (30304/30304), done.
HEAD is now at 1c99518c6f8 Merge pull request #170444 from mdlayher/mdl-corerad-120
$ nix-env --option system x86_64-linux -f /home/xxx/.cache/nixpkgs-review/pr-170459-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff ab35e3e6139426146291319a2c4128b90833faba
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/xxx/.cache/nixpkgs-review/pr-170459-1/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
sov (init at 2022-04-26)

warning: ignoring the user-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/xxx/.cache/nixpkgs-review/pr-170459-1/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
building '/nix/store/i7md3aqvl6wy49jc17vwjga7akiqwybs-sov-unstable-2022-04-26.drv'...
building '/nix/store/bdzkcq046ylyaczq7yfcq8vfyz1ysz47-review-shell.drv'...

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/170459

1 package built:
sov

$ nix-shell /home/xxx/.cache/nixpkgs-review/pr-170459-1/shell.nix
```
