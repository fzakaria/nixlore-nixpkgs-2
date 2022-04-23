From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.22.2 -> 1.24.0
Date: Sat, 23 Apr 2022 04:22:41 +0000
Message-ID: <169896.c1107357826@nixpkgs.nixlore.dev>
In-Reply-To: <169896@nixpkgs.nixlore.dev>
References: <169896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169896#issuecomment-1107357826
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 169896"`:
```shell
[xxx@xxx:~/projects/nixpkgs]$ NIX_PATH="nixpkgs=./" nix-shell -p nixpkgs-review --run "nixpkgs-review pr 169896"
<snip>
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/169896/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
   9dc12546ab3..79d81ff4a80  master                -> refs/nixpkgs-review/0
   df6d1ee32ac..c7b93bcdd18  refs/pull/169896/head -> refs/nixpkgs-review/1
$ git worktree add /home/xxx/.cache/nixpkgs-review/pr-169896/nixpkgs 79d81ff4a80deddca317e46faab31d9d6df88cd4
Preparing worktree (detached HEAD 79d81ff4a80)
Updating files: 100% (30254/30254), done.
HEAD is now at 79d81ff4a80 Merge pull request #169261 from r-ryantm/auto-update/python3.10-vispy
$ nix-env --option system x86_64-linux -f /home/xxx/.cache/nixpkgs-review/pr-169896/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff c7b93bcdd1899399f92f9e5eb1f1fbf8b38e62c0
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/xxx/.cache/nixpkgs-review/pr-169896/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
tailscale (1.22.2 → 1.24.0)

warning: ignoring the user-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/xxx/.cache/nixpkgs-review/pr-169896/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
building '/nix/store/xjahmkv7n3g1c8qpj4ijx4sykw8my6p3-review-shell.drv'...

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/169896

1 package built:
tailscale

$ nix-shell /home/xxx/.cache/nixpkgs-review/pr-169896/shell.nix
[nix-shell:~/.cache/nixpkgs-review/pr-169896]$
```
