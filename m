From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: 1.3 -> 1.4
Date: Fri, 11 Nov 2022 22:35:53 +0000
Message-ID: <200766.c1312242171@nixpkgs.nixlore.dev>
In-Reply-To: <200766@nixpkgs.nixlore.dev>
References: <200766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200766#issuecomment-1312242171
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

Tested by a playing a two races. Won one, lost the other.

```
$ nix-review pr 200766
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/200766/head:refs/nixpkgs-review/1
remote: Enumerating objects: 18, done.
remote: Counting objects: 100% (18/18), done.
remote: Compressing objects: 100% (15/15), done.
remote: Total 18 (delta 5), reused 12 (delta 2), pack-reused 0
Unpacking objects: 100% (18/18), 21.73 KiB | 1.21 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   3e2bc675f2f..1e48d84b8c6  master                -> refs/nixpkgs-review/0
 + bab1ba485c5...6e471d82124 refs/pull/200766/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/tom/.cache/nixpkgs-review/pr-200766-1/nixpkgs 1e48d84b8c6633482f7fed890d509254832ed5ae
Preparing worktree (detached HEAD 1e48d84b8c6)
Updating files: 100% (32686/32686), done.
HEAD is now at 1e48d84b8c6 Merge pull request #200741 from trofi/fuse-7z-ng-zhf-fix
$ git merge --no-commit --no-ff 6e471d82124dc5778af8183ba52151c4599f51bb
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/tom/.cache/nixpkgs-review/pr-200766-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/200766

1 package built:
superTuxKart

$ nix-shell /home/tom/.cache/nixpkgs-review/pr-200766-1/shell.nix
```
