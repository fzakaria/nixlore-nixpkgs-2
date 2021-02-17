From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zasm: 4.2.6 -> 4.4.7, fix darwin build and cross-compilation
Date: Wed, 17 Feb 2021 16:00:25 +0000
Message-ID: <113402.c780659360@nixpkgs.nixlore.dev>
In-Reply-To: <113402@nixpkgs.nixlore.dev>
References: <113402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113402#issuecomment-780659360
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben Does this build for you still on MacOS? I tried to build this via nixpkgs-review on Darwin and it failed for me.
```
❯❯❯  nixpkgs-review pr 113402 --eval local
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/113402/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 7 (delta 4), reused 7 (delta 4), pack-reused 0
Unpacking objects: 100% (7/7), 1.10 KiB | 188.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   478c52b7e54..f1bb6330342  master                -> refs/nixpkgs-review/0
 + c4a3e021a9a...a4e2d7e0c60 refs/pull/113402/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/marek/.cache/nixpkgs-review/pr-113402/nixpkgs f1bb633034222cc151d92dffe9dba438016c9e68
Preparing worktree (detached HEAD f1bb6330342)
Updating files: 100% (24454/24454), done.
HEAD is now at f1bb6330342 Merge pull request #113378 from siraben/knightos-build-graph-reduction
$ nix-env -f /Users/marek/.cache/nixpkgs-review/pr-113402/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit a4e2d7e0c60ae6c27affd9073d1dac3b13497fe0
Automatic merge went well; stopped before committing as requested
$ nix-env -f /Users/marek/.cache/nixpkgs-review/pr-113402/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
zasm (init at 4.4.7)

warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/marek/.cache/nixpkgs-review/pr-113402/build.nix
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
hash mismatch in fixed-output derivation '/nix/store/0dn4khwiycs6izfdxxfywjq1lk18904x-source':
  wanted: sha256:0rpz9x62njvm7fr4x2qc6w9didb5glx5f3amnb3bwjrjj23dxxir
  got:    sha256:0lfql6vmalsqljwjkv0wpxlcgr63qnj3rwh0vnq5r9jqcbkzq5sw
cannot build derivation '/nix/store/yix1xyra1izkiz5jp4j78k87wrkamm9w-zasm-4.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/258saj44qw17qdwaz8cbbdh21jf3dvr2-env.drv': 1 dependencies couldn't be built
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------- nix
build of '/nix/store/258saj44qw17qdwaz8cbbdh21jf3dvr2-env.drv' failed

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/113402

1 package failed to build:
zasm

warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------- nix
build log of '/nix/store/yix1xyra1izkiz5jp4j78k87wrkamm9w-zasm-4.4.7.drv' is not available
$ nix-shell /Users/marek/.cache/nixpkgs-review/pr-113402/shell.nix
```
I think the change of sha256 fixed NixOS but broke MacOS?
