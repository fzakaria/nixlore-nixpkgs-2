From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vncdo: 0.11.2 -> 0.12.0
Date: Tue, 08 Dec 2020 20:30:21 +0000
Message-ID: <106380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106380
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Needed this in a project that uses vncdotool but it seems we've only supported the Python 2 variant since f8df74be4b4be4e9ddff6292c6600983357fbd54

Not sure if there are any functional differences or how well it works now, but the project I needed this for did stop complaining about missing imports for `vncdotool` and both Python 2 and Python 3 variants did build successfully.

Tests seemed to work fine with Python 3, but I wasn't able to get them working with Python 2, though I figure that's not too important now that Python 2 is EOL, etc.

`nixpkgs-review` seems to be happy?

`nixpkgs review rev HEAD`
```
vncdo/python2-and-3-support [$] ❯ nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 69, done.
remote: Counting objects: 100% (54/54), done.
remote: Compressing objects: 100% (13/13), done.
remote: Total 30 (delta 22), reused 18 (delta 14), pack-reused 0
Unpacking objects: 100% (30/30), 3.39 KiB | 267.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   3c535791c86..4a7bcab1d0a  master     -> refs/nixpkgs-review/0
$ git worktree add /home/evanjs/.cache/nixpkgs-review/rev-02860258e93460653967450b38fc6750f85b6ae1/nixpkgs 4a7bcab1d0a61d69688156376d5cdb38d81edff2
Preparing worktree (detached HEAD 4a7bcab1d0a)
Updating files: 100% (23482/23482), done.
HEAD is now at 4a7bcab1d0a flask-appbuilder: fix flask-babel dep
$ nix-env -f /home/evanjs/.cache/nixpkgs-review/rev-02860258e93460653967450b38fc6750f85b6ae1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 02860258e93460653967450b38fc6750f85b6ae1
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/evanjs/.cache/nixpkgs-review/rev-02860258e93460653967450b38fc6750f85b6ae1/nixpkgs -qaP --xml --out-path --show-trace --meta
3 packages added:
python37Packages.vncdo (init at 0.12.0) python38Packages.vncdo (init at 0.12.0) python39Packages.vncdo (init at 0.12.0)

1 package updated:
vncdo (0.11.2 → 0.12.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/evanjs/.cache/nixpkgs-review/rev-02860258e93460653967450b38fc6750f85b6ae1/build.nix
3 packages built:
python37Packages.vncdo vncdo python39Packages.vncdo

$ nix-shell /home/evanjs/.cache/nixpkgs-review/rev-02860258e93460653967450b38fc6750f85b6ae1/shell.nix
these 4 paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/63fv8bz35y6nkyif07mym7646n6qk4ns-bash-interactive-4.4-p23-dev
  /nix/store/82lxhlys1kvkvk9xlf8qd3ri6lwa43d3-bash-interactive-4.4-p23-info
  /nix/store/ab516d4hzp1z7nq8wqq3igzgagmnrc8j-bash-interactive-4.4-p23-doc
  /nix/store/l5pjvli9ln63yvnib9cmwvnq53sg5rby-bash-interactive-4.4-p23-man
copying path '/nix/store/ab516d4hzp1z7nq8wqq3igzgagmnrc8j-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/82lxhlys1kvkvk9xlf8qd3ri6lwa43d3-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/l5pjvli9ln63yvnib9cmwvnq53sg5rby-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/63fv8bz35y6nkyif07mym7646n6qk4ns-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
```
###### Things done
* Use `pythonPackages` instead of `python2Packages`

* Add `vncdo` to `top-level/python-packages` so the library can be used by
other Python programs
* Use `toPythonApplication` for vnc in `top-level/all-packages`
* run tests if using Python 3+

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106380
base-commit: 253de1fcdb3b82a74a0bf128a7ae2a7b2fed0932
