From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sirula: init at unstable-2021-07-11
Date: Sun, 01 Aug 2021 01:03:48 +0000
Message-ID: <132241.c890425933@nixpkgs.nixlore.dev>
In-Reply-To: <132241@nixpkgs.nixlore.dev>
References: <132241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132241#issuecomment-890425933
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I've updated as `gpl3Plus` as the license blurb specifies "... or (at your option) any later version."

  Output of `nixpkgs-review pr 132241` on my x64 linux machine
```
[xxx@xxx]:~/projects/nixpkgs> NIX_PATH="nixpkgs=./" nix-shell -p nixpkgs-review --run "nixpkgs-review pr 132241"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/132241/head:refs/nixpkgs-review/1
remote: Enumerating objects: 73, done.
remote: Counting objects: 100% (69/69), done.
remote: Compressing objects: 100% (36/36), done.
remote: Total 73 (delta 40), reused 49 (delta 31), pack-reused 4
Unpacking objects: 100% (73/73), 93.01 KiB | 1.33 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   1cfc98dca07..5a31693682b  master                -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/132241/head -> refs/nixpkgs-review/1
$ git worktree add /home/xxx/.cache/nixpkgs-review/pr-132241/nixpkgs 5a31693682bf737686a143107120960db8fdefdb
Preparing worktree (detached HEAD 5a31693682b)
Updating files: 100% (27219/27219), done.
HEAD is now at 5a31693682b Merge pull request #132261 from AndersonTorres/new-arcan
$ nix-env --option system x86_64-linux -f /home/xxx/.cache/nixpkgs-review/pr-132241/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 144841139bd196d51523a298561e645275c3a37a
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/xxx/.cache/nixpkgs-review/pr-132241/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
sirula (init at 574725bc307fc704c42380cd0fa50b0b80c4764d)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/xxx/.cache/nixpkgs-review/pr-132241/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/132241

1 package built:
sirula

$ nix-shell /home/xxx/.cache/nixpkgs-review/pr-132241/shell.nix
```
