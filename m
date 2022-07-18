From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Mon, 18 Jul 2022 21:51:35 +0000
Message-ID: <182015.c1188357096@nixpkgs.nixlore.dev>
In-Reply-To: <182015@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#issuecomment-1188357096
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing report (not sure if it’s relevant since there are no packages depending on it):

``` console
$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
this path will be fetched (0.03 MiB download, 0.13 MiB unpacked):
  /nix/store/0g1hfy64vsqk1k7v5avjnxi8cql8rdwm-nixpkgs-review-2.6.4
copying path '/nix/store/0g1hfy64vsqk1k7v5avjnxi8cql8rdwm-nixpkgs-review-2.6.4' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (5/5), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 7 (delta 0), reused 0 (delta 0), pack-reused 2
Unpacking objects: 100% (7/7), 145.78 KiB | 1.03 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   5e39406e007..f2c952b6883  master     -> refs/nixpkgs-review/0
$ git worktree add /home/wenzel/.cache/nixpkgs-review/rev-cc3f24b4545892bd67d4ccb48d7f33c54936a297/nixpkgs f2c952b68837c2437b88039ff01149bb0954e6e0
Preparing worktree (detached HEAD f2c952b6883)
Updating files: 100% (31112/31112), done.
HEAD is now at f2c952b6883 pythonModules.polars: mark as broken
$ nix-env --option system x86_64-linux -f /home/wenzel/.cache/nixpkgs-review/rev-cc3f24b4545892bd67d4ccb48d7f33c54936a297/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff cc3f24b4545892bd67d4ccb48d7f33c54936a297
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/wenzel/.cache/nixpkgs-review/rev-cc3f24b4545892bd67d4ccb48d7f33c54936a297/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
midi-trigger (init at 0.0.4)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/wenzel/.cache/nixpkgs-review/rev-cc3f24b4545892bd67d4ccb48d7f33c54936a297/build.nix
1 package built:
midi-trigger

$ nix-shell /home/wenzel/.cache/nixpkgs-review/rev-cc3f24b4545892bd67d4ccb48d7f33c54936a297/shell.nix
these 4 paths will be fetched (0.55 MiB download, 2.67 MiB unpacked):
  /nix/store/01bkry44wndk7m5d1bi3gyfmc3izs9lz-bash-interactive-5.1-p16-dev
  /nix/store/2aj5gchjipzd8y2bnl91038ypf599gxg-bash-interactive-5.1-p16-doc
  /nix/store/9g6xbz9la8mnhiy8h0hbnizsp1qihy1p-bash-interactive-5.1-p16-man
  /nix/store/hbfmxc331mma5p6ss5rfxn9fyqx77fn0-bash-interactive-5.1-p16-info
copying path '/nix/store/hbfmxc331mma5p6ss5rfxn9fyqx77fn0-bash-interactive-5.1-p16-info' from 'https://cache.nixos.org'...
copying path '/nix/store/2aj5gchjipzd8y2bnl91038ypf599gxg-bash-interactive-5.1-p16-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/01bkry44wndk7m5d1bi3gyfmc3izs9lz-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9g6xbz9la8mnhiy8h0hbnizsp1qihy1p-bash-interactive-5.1-p16-man' from 'https://cache.nixos.org'...
```
