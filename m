From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Mon, 03 Oct 2022 20:14:50 +0000
Message-ID: <187960.c1265978048@nixpkgs.nixlore.dev>
In-Reply-To: <187960@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#issuecomment-1265978048
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try to run nixpkgs-review? As if i pull in the files manually to my own repo, it also builds successfully. It may be an issue with `nixpkgs-review` itself? As it does happen on both of my computers, one running NixOS and the other Fedora.

Running nixpkgs-review pr 187960 on NixOS Unstable
```
…/nixpkgs master *1 % nixpkgs-review pr 187960
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/187960/head:refs/nixpkgs-review/1
remote: Enumerating objects: 67841, done.
remote: Counting objects: 100% (44650/44650), done.
remote: Compressing objects: 100% (14262/14262), done.
remote: Total 37516 (delta 25458), reused 32032 (delta 20708), pack-reused 0
Receiving objects: 100% (37516/37516), 19.62 MiB | 7.69 MiB/s, done.
Resolving deltas: 100% (25458/25458), completed with 1016 local objects.
From https://github.com/NixOS/nixpkgs
   3b104056ffa..960e4e772bf  master                -> refs/nixpkgs-review/0
   3fcf17c3484..1abe038db93  refs/pull/187960/head -> refs/nixpkgs-review/1
$ git worktree add /home/sofi/.cache/nixpkgs-review/pr-187960/nixpkgs 960e4e772bff4c1900e5730df1d1da9016c17aa5
Preparing worktree (detached HEAD 960e4e772bf)
Updating files: 100% (32107/32107), done.
HEAD is now at 960e4e772bf input-remapper: 1.4.2 -> 1.5.0 (#191967)
$ git merge --no-commit --no-ff 1abe038db935f54db3669d705ebb3cd05a4651fd
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
error: undefined variable 'kdialog'

       at /home/sofi/.cache/nixpkgs-review/pr-187960/nixpkgs/pkgs/games/heroic/fhsenv.nix:18:5:

           17|     gnome.zenity
           18|     kdialog
             |     ^
           19|     mangohud
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/77glclqj7xxhk5x8iw25xy859h4p4a6j-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmppxi692hg; }) failed to run, /tmp/tmppxi692hg was stored inspection
https://github.com/NixOS/nixpkgs/pull/187960 failed to build
$ git worktree prune
```
