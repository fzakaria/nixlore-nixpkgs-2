From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 1.7.5 -> 1.8.7
Date: Tue, 29 Dec 2020 20:48:30 +0000
Message-ID: <106074.c752236432@nixpkgs.nixlore.dev>
In-Reply-To: <106074@nixpkgs.nixlore.dev>
References: <106074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106074#issuecomment-752236432
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything is working:
```
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 106074"                                                                          
this path will be fetched (0.04 MiB download, 0.15 MiB unpacked):
  /nix/store/hma4whbv7bq92xysiz8lafpvcw9xfr96-nixpkgs-review-2.5.0
copying path '/nix/store/hma4whbv7bq92xysiz8lafpvcw9xfr96-nixpkgs-review-2.5.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/106074/head:refs/nixpkgs-review/1
remote: Enumerating objects: 2162, done.
remote: Counting objects: 100% (2162/2162), done.
remote: Total 3873 (delta 2162), reused 2162 (delta 2162), pack-reused 1711
Receiving objects: 100% (3873/3873), 2.60 MiB | 2.31 MiB/s, done.
Resolving deltas: 100% (2813/2813), completed with 825 local objects.
From https://github.com/NixOS/nixpkgs
   ae46445e624..e71df047a0e  master                -> refs/nixpkgs-review/0
 + d27486656c3...4e95613bcc8 refs/pull/106074/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-106074-1/nixpkgs e71df047a0e0244a6b84bba506d0284fd093deb5
Preparing worktree (detached HEAD e71df047a0e)
HEAD is now at e71df047a0e Merge pull request #107896 from mmahut/terraform-provider-vercel
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-106074-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 4e95613bcc801419e2c73c67174831751553fe1a
Updating e71df047a0e..4e95613bcc8
Fast-forward
 pkgs/applications/misc/zettlr/default.nix | 15 +++++++++------
 pkgs/top-level/all-packages.nix           |  5 ++++-
 2 files changed, 13 insertions(+), 7 deletions(-)
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-106074-1/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
zettlr (1.7.5 → 1.8.1)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-106074-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/106074

1 package built:
zettlr
```
