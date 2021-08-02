From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.better-mouse-mode: init at 2021-08-02
Date: Mon, 02 Aug 2021 18:34:38 +0000
Message-ID: <132437.r720486999@nixpkgs.nixlore.dev>
In-Reply-To: <132437@nixpkgs.nixlore.dev>
References: <132437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132437#pullrequestreview-720486999
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, builds just fine:
```
$ nixpkgs-review pr 132437
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/132437/head:refs/nixpkgs-review/1
remote: Enumerating objects: 8, done.
remote: Counting objects: 100% (8/8), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 8 (delta 3), reused 7 (delta 3), pack-reused 0
Unpacking objects: 100% (8/8), 80.72 KiB | 6.73 MiB/s, done.
From ssh://github.com/NixOS/nixpkgs
   d4826151d44..0d0a612f404  master                -> refs/nixpkgs-review/0
   c20a1809374..f27dd09ec11  refs/pull/132437/head -> refs/nixpkgs-review/1
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-132437/nixpkgs 0d0a612f404ec5ce1bb0bec081812417563fb4eb
Preparing worktree (detached HEAD 0d0a612f404)
Updating files: 100% (27244/27244), done.
HEAD is now at 0d0a612f404 Merge pull request #132353 from Ma27/bump-captive-browser
$ git merge --no-commit f27dd09ec11e951df0c9b77c02795d912011983c
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-132437/build.nix
[3 built, 57 copied (335.4 MiB), 71.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/132437
1 package built:
tmuxPlugins.better-mouse-mode

$ nix-shell /home/matt/.cache/nixpkgs-review/pr-132437/shell.nix
these paths will be fetched (1.96 MiB download, 11.66 MiB unpacked):
  /nix/store/39k586qrghljxiyqvv72ni5fk89vshib-bash-interactive-4.4-p23
  /nix/store/lpas0k4ca636czq0na9jv1wlbf10r5ww-bash-interactive-4.4-p23-doc
  /nix/store/nfvkbp8rvlfm9n1v4rv243hwrdpmwr9v-bash-interactive-4.4-p23-info
  /nix/store/qd39ja6l01kylh3k5bd4s06v7s9q05hv-readline-7.0p5
  /nix/store/qs5pgxnsmh2rb52x380warjcv9cs4x9b-bash-interactive-4.4-p23-man
  /nix/store/wv1mbc34jaws00lyhgqr6aix5ql0c1r6-bash-interactive-4.4-p23-dev
  /nix/store/yn7nd41grg2mzvzliphalk70hs0rfpdr-ncurses-6.2
copying path '/nix/store/lpas0k4ca636czq0na9jv1wlbf10r5ww-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/nfvkbp8rvlfm9n1v4rv243hwrdpmwr9v-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/qs5pgxnsmh2rb52x380warjcv9cs4x9b-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/yn7nd41grg2mzvzliphalk70hs0rfpdr-ncurses-6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qd39ja6l01kylh3k5bd4s06v7s9q05hv-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/39k586qrghljxiyqvv72ni5fk89vshib-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/wv1mbc34jaws00lyhgqr6aix5ql0c1r6-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-132437]$ 
```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
