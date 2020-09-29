From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.aionotify: init at 0.2.0
Date: Tue, 29 Sep 2020 14:02:36 +0000
Message-ID: <98406.c700726290@nixpkgs.nixlore.dev>
In-Reply-To: <98406@nixpkgs.nixlore.dev>
References: <98406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98406#issuecomment-700726290
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Done, sorry for the unnecessary work. But should work now:

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 98406"       
these paths will be fetched (0.09 MiB download, 0.42 MiB unpacked):
  /nix/store/1f7ckaqwr5pgjc0rcvcylwjzv4i8pvkn-nixpkgs-review-2.4.0
  /nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev
copying path '/nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1f7ckaqwr5pgjc0rcvcylwjzv4i8pvkn-nixpkgs-review-2.4.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/98406/head:refs/nixpkgs-review/1
$ git worktree add /home/thiagoko/.cache/nixpkgs-review/pr-98406/nixpkgs b76670f139e140afe0f49016e0beb85b086add48
Preparing worktree (detached HEAD b76670f139e)
Updating files: 100% (22805/22805), done.
HEAD is now at b76670f139e duf: 0.3.0 -> 0.3.1 (#99092)
$ nix-env -f /home/thiagoko/.cache/nixpkgs-review/pr-98406/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit ba0c83e44f6ff8a5c67137d481a16c93de641f75
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiagoko/.cache/nixpkgs-review/pr-98406/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
python3.7-aionotify-v0.2.0 python3.8-aionotify-v0.2.0

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiagoko/.cache/nixpkgs-review/pr-98406/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[4 built, 29 copied (103.7 MiB), 20.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/98406
2 packages built:
python37Packages.aionotify python38Packages.aionotify

$ nix-shell /home/thiagoko/.cache/nixpkgs-review/pr-98406/shell.nix
these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/3qhafmf9yj5nyyrnm9xnil6vl6gglsf5-bash-interactive-4.4-p23-info
  /nix/store/546gk8pnvdya2m2a6y791ppr71wj2imq-bash-interactive-4.4-p23-doc
  /nix/store/l2g6my7nykfshahijqnk7gy7s5lq2r3k-bash-interactive-4.4-p23-man
  /nix/store/rlknkw60sngvky1rkrdws0qik3scjcln-bash-interactive-4.4-p23-dev
copying path '/nix/store/546gk8pnvdya2m2a6y791ppr71wj2imq-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/3qhafmf9yj5nyyrnm9xnil6vl6gglsf5-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/l2g6my7nykfshahijqnk7gy7s5lq2r3k-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/rlknkw60sngvky1rkrdws0qik3scjcln-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-98406]$ 
```

But I learned a lot from this PR, thanks for the inputs :+1: .
