From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.9.0 -> 3.9.1
Date: Tue, 25 Jul 2023 20:21:52 +0000
Message-ID: <245428.c1650500756@nixpkgs.nixlore.dev>
In-Reply-To: <245428@nixpkgs.nixlore.dev>
References: <245428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245428#issuecomment-1650500756
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what happend in the repo but i get a hash missmatch when trying to build.


```
LANG=C nixpkgs-review pr 245428
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/245428/head:refs/nixpkgs-review/1
$ git worktree add /home/shawn/.cache/nixpkgs-review/pr-245428-2/nixpkgs 4076c4f668ca521a09262693a4f9a231a9206a88
Preparing worktree (detached HEAD 4076c4f668c)
Updating files: 100% (36341/36341), done.
HEAD is now at 4076c4f668c urh: enable on unix
$ git merge --no-commit --no-ff 24b6709bd2ef739dc995755b620a2b91a2ec025f
Automatic merge went well; stopped before committing as requested
$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/shawn/.cache/nixpkgs-review/pr-245428-2/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/dm1gmf3fqsckacdgnpdijlgxh43r0c6l-source.drv':
         specified: sha256-Ipcmra60NgSJut5wZJFsWz/QjNBnW7zg1TpCpSid/sM=
            got:    sha256-DQM7n7rTk1q+F8H8OpiEgg1pvIzQw2UwBObbj20O5MQ=
error: 1 dependencies of derivation '/nix/store/w2sr5jnqskbq6dkkvmrkchilcs4bra38-nextcloud-client-3.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jgzn8vy0cgfyah6f32r27qhx5vl4vxwg-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/245428

2 packages failed to build:
nextcloud-client nextcloud-client.dev

```
