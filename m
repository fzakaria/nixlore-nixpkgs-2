From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Thu, 09 Feb 2023 21:41:11 +0000
Message-ID: <215551.c1424875460@nixpkgs.nixlore.dev>
In-Reply-To: <215551@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#issuecomment-1424875460
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this pr on with single user Nix install:

```
$ nixpkgs-review pr https://github.com/NixOS/nixpkgs/pull/215551
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/215551/head:refs/nixpkgs-review/1
remote: Enumerating objects: 29, done.
remote: Counting objects: 100% (26/26), done.
remote: Compressing objects: 100% (18/18), done.
remote: Total 29 (delta 8), reused 15 (delta 7), pack-reused 3
Unpacking objects: 100% (29/29), 334.75 KiB | 856.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master                -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/215551/head -> refs/nixpkgs-review/1
$ git worktree add /home/nsoffer/.cache/nixpkgs-review/pr-215551/nixpkgs 9f6c8925bc19ab67292da521948e5840de807ffd
Preparing worktree (detached HEAD 9f6c8925bc1)
Updating files: 100% (33698/33698), done.
HEAD is now at 9f6c8925bc1 Merge pull request #215548 from dotlambda/keepass-2.53.1
$ git merge --no-commit --no-ff 4a5e1f4389bfc322c0b55dcf48a1ed9205011987
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/nsoffer/.cache/nixpkgs-review/pr-215551/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/215551

1 package built:
blkhash

$ which blksum
/nix/store/yglgri66zfpyfsvgbgspij7kzzczzn9n-blkhash-0.6.1/bin/blksum

$ tree /nix/store/yglgri66zfpyfsvgbgspij7kzzczzn9n-blkhash-0.6.1
/nix/store/yglgri66zfpyfsvgbgspij7kzzczzn9n-blkhash-0.6.1
├── bin
│   └── blksum
├── include
│   └── blkhash.h
├── lib
│   ├── libblkhash.so -> libblkhash.so.0
│   ├── libblkhash.so.0 -> libblkhash.so.0.6.1
│   ├── libblkhash.so.0.6.1
│   └── pkgconfig
│       └── blkhash.pc
└── share
    └── man
        ├── man1
        │   └── blksum.1.gz
        └── man3
            ├── blkhash_final.3.gz
            ├── blkhash_free.3.gz
            ├── blkhash_new.3.gz
            ├── blkhash_update.3.gz
            └── blkhash_zero.3.gz

$ blksum /data/tmp/demo/fedora-35.raw 
6e5c00c995056319d52395f8d91c7f84725ae3da69ffcba4de4c7d22cff713a5  /data/tmp/demo/fedora-35.raw

$ blksum /data/tmp/demo/fedora-35.qcow2 
6e5c00c995056319d52395f8d91c7f84725ae3da69ffcba4de4c7d22cff713a5  /data/tmp/demo/fedora-35.qcow2

$ time blksum /data/tmp/demo/empty-8t.raw 
4750314ad6d0ab2e7f6508706e611434fa5f41859e5ff11434e2e37141dbced5  /data/tmp/demo/empty-8t.raw

real	0m2.526s
user	0m9.739s
sys	0m0.086s
```

blksum looks funcional.

Looks like all other files look right, but I don't know enough about Nix to detect issues.

Issues:

- blksum depends on qemu-nbd, provided by qemu-img on Fedora/CentOS. On Nix it seems that you have to install the full qemu package to get qemu-nbd. My test worked since qemu-img was already installed from the Fedora package. So I think this package need to require the qemu package on Nix.

Otherwise it is awesome to see this package here, thanks @noisersup!
