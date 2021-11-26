From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-mirror: init at 0.5.0
Date: Fri, 26 Nov 2021 17:18:58 +0000
Message-ID: <147297.c980176277@nixpkgs.nixlore.dev>
In-Reply-To: <147297@nixpkgs.nixlore.dev>
References: <147297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147297#issuecomment-980176277
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be good to go :)

```shell
[xxx@xxx]:~/projects/nixpkgs> nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
these 2 paths will be fetched (0.09 MiB download, 0.42 MiB unpacked):
  /nix/store/mj03ngg8sq0m7x8za9mlb9mmp3f0l0pg-nixpkgs-review-2.6.3
  /nix/store/sc4zj3a736kyrfiv2ig7h1ycmmr77cdv-bash-interactive-5.1-p8-dev
copying path '/nix/store/sc4zj3a736kyrfiv2ig7h1ycmmr77cdv-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mj03ngg8sq0m7x8za9mlb9mmp3f0l0pg-nixpkgs-review-2.6.3' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
   20a166d2603..9dc12546ab3  master     -> refs/nixpkgs-review/0
$ git worktree add /home/xxx/.cache/nixpkgs-review/rev-b71ed45cfc402ee498b973dc919e8bcf433deeea/nixpkgs 9dc12546ab3d3b619a79ebecc1d6759b4f1f2024
Preparing worktree (detached HEAD 9dc12546ab3)
Updating files: 100% (29020/29020), done.
HEAD is now at 9dc12546ab3 Merge pull request #147030 from jtojnar/linkchecker
$ nix-env --option system x86_64-linux -f /home/xxx/.cache/nixpkgs-review/rev-b71ed45cfc402ee498b973dc919e8bcf433deeea/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff b71ed45cfc402ee498b973dc919e8bcf433deeea
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/xxx/.cache/nixpkgs-review/rev-b71ed45cfc402ee498b973dc919e8bcf433deeea/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
wl-mirror (init at 0.5.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/xxx/.cache/nixpkgs-review/rev-b71ed45cfc402ee498b973dc919e8bcf433deeea/build.nix
1 package built:
wl-mirror

$ nix-shell /home/xxx/.cache/nixpkgs-review/rev-b71ed45cfc402ee498b973dc919e8bcf433deeea/shell.nix
```
