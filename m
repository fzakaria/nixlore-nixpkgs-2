From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: 3.11.0 -> 3.12.0
Date: Mon, 04 Sep 2023 08:12:43 +0000
Message-ID: <252888.c1704812912@nixpkgs.nixlore.dev>
In-Reply-To: <252888@nixpkgs.nixlore.dev>
References: <252888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252888#issuecomment-1704812912
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 252888"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/252888/head:refs/nixpkgs-review/1
remote: Enumerating objects: 6268, done.
remote: Counting objects: 100% (3281/3281), done.
remote: Compressing objects: 100% (49/49), done.
remote: Total 6268 (delta 3248), reused 3244 (delta 3229), pack-reused 2987
Receiving objects: 100% (6268/6268), 7.08 MiB | 22.46 MiB/s, done.
Resolving deltas: 100% (4370/4370), completed with 765 local objects.
From https://github.com/NixOS/nixpkgs
   83f55e3bda62..ae24e3e528c9  master                -> refs/nixpkgs-review/0
 + 3f37852ca2a7...fe9caffc3c8a refs/pull/252888/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/sei40kr/.cache/nixpkgs-review/pr-252888/nixpkgs ae24e3e528c90aee944c5ca23fab715d72d6b1f2
Preparing worktree (detached HEAD ae24e3e528c9)
Updating files: 100% (37118/37118), done.
HEAD is now at ae24e3e528c9 Add a few packages for Coq 8.18 and MathComp 2.0
$ git merge --no-commit --no-ff fe9caffc3c8a0c36699398de0ac4cf4020a569f3
Already up to date.
$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/sei40kr/.cache/nixpkgs-review/pr-252888/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/252888

1 package built:
zinit

warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/4zgysf79h10wapsh3vdxd9pjqqpp67vq-zinit-3.12.0.drv^*'
$ /nix/store/ywlpcc5zikgjhgcv09avzyz7p1sd0f3b-nix-2.15.1/bin/nix-shell /home/sei40kr/.cache/nixpkgs-review/pr-252888/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-252888]$ zsh -fd
thinkpad% ls
build.nix  logs  nixpkgs  report.json  report.md  results  shell.nix
thinkpad% . results/zinit/share/zinit/zinit.zsh
cp: cannot stat '/home/sei40kr/.cache/nixpkgs-review/pr-252888/results/zinit/share/zinit/doc/zinit.1': No such file or directory
```

It throws an error on load. See my comment for details:
https://github.com/NixOS/nixpkgs/pull/251894#issuecomment-1699374558
