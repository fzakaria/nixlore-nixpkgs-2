From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpy: unbreak on python3.9
Date: Sun, 27 Dec 2020 20:57:06 +0000
Message-ID: <107653.c751515139@nixpkgs.nixlore.dev>
In-Reply-To: <107653@nixpkgs.nixlore.dev>
References: <107653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107653#issuecomment-751515139
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a flaky test -- it worked for me on linux x64. But `239.213s` is a bit too long anyways, so I'll disable some more tests.

```
[mcgibbon@pn50:~/projects/nixpkgs/pkgs/development/python-modules]$ nixpkgs-review pr 107653
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/107653/head:refs/nixpkgs-review/1
remote: Enumerating objects: 393, done.
remote: Counting objects: 100% (393/393), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 587 (delta 388), reused 388 (delta 388), pack-reused 194
Receiving objects: 100% (587/587), 472.80 KiB | 5.20 MiB/s, done.
Resolving deltas: 100% (423/423), completed with 160 local objects.
From https://github.com/NixOS/nixpkgs
   9ed0fa8cf38..05140d25dcb  master                -> refs/nixpkgs-review/0
 + 0b4e4bcb055...e4fb207180c refs/pull/107653/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/mcgibbon/.cache/nixpkgs-review/pr-107653/nixpkgs 05140d25dcb5f491613b0c76bd39eecd97241948
Preparing worktree (detached HEAD 05140d25dcb)
HEAD is now at 05140d25dcb Merge pull request #105462 from ruuda/mypy-mypyc
$ git merge --no-commit e4fb207180c7d1442f85c4c441bc694a00c23d7d
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/mcgibbon/.cache/nixpkgs-review/pr-107653/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/107653

9 packages built:
python37Packages.gpy python37Packages.gpyopt python37Packages.paramz python38Packages.gpy python38Packages.gpyopt python38Packages.paramz python39Packages.gpy python39Packages.gpyopt python39Packages.paramz
```
