From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.texdoc: build Data.tlpdb.lua
Date: Mon, 21 Jun 2021 06:12:08 +0000
Message-ID: <127492.r688059178@nixpkgs.nixlore.dev>
In-Reply-To: <127492@nixpkgs.nixlore.dev>
References: <127492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127492#pullrequestreview-688059178
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I am reviewing from NixOS with sandbox enabled.
- Running `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` succeeds. logs
<pre>
these 2 paths will be fetched (0.09 MiB download, 0.40 MiB unpacked):
  /nix/store/4cbfz95883qj70siyfj0jnal71hdrpsy-bash-interactive-4.4-p23-dev
  /nix/store/8ccxxh4rd63mqaahn11k82vphk6x01in-nixpkgs-review-2.6.0
copying path '/nix/store/4cbfz95883qj70siyfj0jnal71hdrpsy-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8ccxxh4rd63mqaahn11k82vphk6x01in-nixpkgs-review-2.6.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 3581, done.
remote: Counting objects: 100% (2148/2148), done.
remote: Compressing objects: 100% (824/824), done.
remote: Total 1612 (delta 1115), reused 1125 (delta 697), pack-reused 0
Receiving objects: 100% (1612/1612), 373.17 KiB | 2.21 MiB/s, done.
Resolving deltas: 100% (1115/1115), completed with 173 local objects.
From https://github.com/NixOS/nixpkgs
   54df51e80cd..7c2d15627a3  master     -> refs/nixpkgs-review/0
$ git worktree add /home/luc/.cache/nixpkgs-review/rev-ba77d3e59279a0765c3ec53126976601bc952a66-dirty/nixpkgs 7c2d15627a3012c5e5af1d1664a53599687cf1d1
Preparing worktree (detached HEAD 7c2d15627a3)
Updating files: 100% (26656/26656), done.
HEAD is now at 7c2d15627a3 Merge pull request #92378 from jnetod/zfs-smb-share-fix
$ nix-env --option system x86_64-linux -f /home/luc/.cache/nixpkgs-review/rev-ba77d3e59279a0765c3ec53126976601bc952a66-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
</pre>

Building with `nix-build -A texlive.combined.scheme-full ./default.nix` succeeds but afterwards `result/bi/texdoc texdoc` fails with
```
Sorry, no documentation found for "texdoc".
If you are unsure about the name, try full-text searching on CTAN.
Search form: <https://www.ctan.org/search/>
```
What do I need to do to properly test this?
