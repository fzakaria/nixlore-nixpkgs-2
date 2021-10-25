From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-exit: init at 1.2.0
Date: Mon, 25 Oct 2021 14:21:11 +0000
Message-ID: <136277.c950980323@nixpkgs.nixlore.dev>
In-Reply-To: <136277@nixpkgs.nixlore.dev>
References: <136277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136277#issuecomment-950980323
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs-review pr 136277
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/136277/head:refs/nixpkgs-review/1
remote: Enumerating objects: 323, done.
remote: Counting objects: 100% (251/251), done.
remote: Compressing objects: 100% (95/95), done.
remote: Total 323 (delta 178), reused 205 (delta 153), pack-reused 72
Receiving objects: 100% (323/323), 645.29 KiB | 1.40 MiB/s, done.
Resolving deltas: 100% (189/189), completed with 59 local objects.
From https://github.com/NixOS/nixpkgs
   69b01e3a223..c750019f9d2  master                -> refs/nixpkgs-review/0
 + b473ba84c40...ca26973880c refs/pull/136277/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/bjorn/.cache/nixpkgs-review/pr-136277/nixpkgs c750019f9d2f3fc9c506e3c49536e431f96e2e41
Preparing worktree (detached HEAD c750019f9d2)
Updating files: 100% (28543/28543), done.
HEAD is now at c750019f9d2 Merge pull request #142849 from figsoda/update-rust-petname
$ nix-env --option system x86_64-linux -f /home/bjorn/.cache/nixpkgs-review/pr-136277/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff ca26973880ca005f0024ebcba79c3f782aaa65f1
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/bjorn/.cache/nixpkgs-review/pr-136277/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
pylint-exit (init at 1.2.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bjorn/.cache/nixpkgs-review/pr-136277/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/av2mwfqgvyv9mj6m2qzcprwlxf133di4-source.drv':
         specified: sha256-ux5BqIoT74KvLZ6JfmhKiZ5mLAJf6Pe120BL6AknKSo=
            got:    sha256-3rIxbRWzZXm5hm5COrJJhWtXBCmh9aF03CSNh4i3jkM=
error: 1 dependencies of derivation '/nix/store/p64j0c4k5q8w3z5shjq7bw6cnn9nchl5-pylint-exit-1.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/in3lqvnkxmz7x57hvk521aplcw8y18ap-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/136277

1 package failed to build:
pylint-exit
```

Can you please update the SHA? I think that would be the only thing missing before testing.
