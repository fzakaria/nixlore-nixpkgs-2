From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncgopher: Init at 0.1.5
Date: Wed, 26 Aug 2020 16:16:13 +0000
Message-ID: <96372.c680979887@nixpkgs.nixlore.dev>
In-Reply-To: <96372@nixpkgs.nixlore.dev>
References: <96372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96372#issuecomment-680979887
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cargo sha256 is not matching for me.

```
[14.5 MiB DL]
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/96372/head:refs/nixpkgs-review/1
remote: Enumerating objects: 13, done.
remote: Counting objects: 100% (13/13), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 16 (delta 6), reused 6 (delta 6), pack-reused 3
Unpacking objects: 100% (16/16), 189.59 KiB | 1.97 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   232dbcc5a13..93b5c08d48f  master     -> refs/nixpkgs-review/0
$ git worktree add /root/.cache/nixpkgs-review/pr-96372/nixpkgs 93b5c08d48f4ef9d6b700301873e6673d20a1170
Preparing worktree (detached HEAD 93b5c08d48f)
Updating files: 100% (22574/22574), done.
HEAD is now at 93b5c08d48f Merge pull request #86449 from sorki/dt-schema
$ git merge --no-commit 7a055c11e4fbace9797b72c81779f74208ec10cc
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /root/.cache/nixpkgs-review/pr-96372/build.nix
hash mismatch in fixed-output derivation '/nix/store/xgplx03hv5v1d15dmqi2p11wrqdzcl5a-ncgopher-0.1.5-vendor.tar.gz':
  wanted: sha256:11gn31jfdbjcp3mcg1c3iyxk3s0dkmiwa64q01zkvd9yw6n9yjv5
  got:    sha256:12r4vgrg2bkr3p61yxcsg02kppg84vn956l0v1vb08i94rxzc8zk
cannot build derivation '/nix/store/8r92zhm8qiqsph172c4r33bj2l35k6zi-ncgopher-0.1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/504z6lj2zjsp959j5xnhy5j8pbkw2rz7-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/504z6lj2zjsp959j5xnhy5j8pbkw2rz7-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/96372
1 package failed to build:
ncgopher

[0.0 MiB DL]
error: build log of '/nix/store/8r92zhm8qiqsph172c4r33bj2l35k6zi-ncgopher-0.1.5.drv' is not available
$ nix-shell /root/.cache/nixpkgs-review/pr-96372/shell.nix
```
