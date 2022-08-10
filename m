From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nfd: init at scm-1
Date: Wed, 10 Aug 2022 00:33:32 +0000
Message-ID: <185715.c1210022347@nixpkgs.nixlore.dev>
In-Reply-To: <185715@nixpkgs.nixlore.dev>
References: <185715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185715#issuecomment-1210022347
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/spencer/.cache/nixpkgs-review/rev-656a817620ccb8a952b9d75fcd48d105d6abd3d9/nixpkgs 08b48b1d0483096ad4af8515ce9e69fe35e3b9e5
Preparing worktree (detached HEAD 08b48b1d048)
Updating files: 100% (31319/31319), done.
HEAD is now at 08b48b1d048 Merge pull request #185846 from PedroHLC/linux_lqx-5.18.16-lqx2
$ nix-env --option system x86_64-linux -f /home/spencer/.cache/nixpkgs-review/rev-656a817620ccb8a952b9d75fcd48d105d6abd3d9/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 656a817620ccb8a952b9d75fcd48d105d6abd3d9
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/spencer/.cache/nixpkgs-review/rev-656a817620ccb8a952b9d75fcd48d105d6abd3d9/nixpkgs -qaP --xml --out-path --show-trace --meta
4 packages added:
lua51Packages.nfd (init at 1) lua52Packages.nfd (init at 1) lua53Packages.nfd (init at 1) luajitPackages.nfd (init at 2.1.0-2022-04-05-nfd-scm-1)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/spencer/.cache/nixpkgs-review/rev-656a817620ccb8a952b9d75fcd48d105d6abd3d9/build.nix
2 packages marked as broken and skipped:
lua52Packages.nfd lua53Packages.nfd

2 packages built:
lua51Packages.nfd luajitPackages.nfd
```
