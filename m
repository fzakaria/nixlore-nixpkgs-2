From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: fix hash
Date: Thu, 28 Jul 2022 03:00:19 +0000
Message-ID: <183147.c1197597185@nixpkgs.nixlore.dev>
In-Reply-To: <183147@nixpkgs.nixlore.dev>
References: <183147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183147#issuecomment-1197597185
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ls /nix/store/na4nj8r1bzfalhq1j99pxz66r4aq9jpf-source
CODE_OF_CONDUCT.md  CONTRIBUTING.md  develop.js  LICENSE  package-lock.json  package.json  README.md  release  tsconfig.json  webpack.config.js
```

Uhh... that's not good.

```console
$ nix-build -A tests.fetchgit
these 2 derivations will be built:
  /nix/store/is14bfirqsj4416286jw5cjkm81ypkfg-nix-source-salted-cfcrgsb53gfi.drv
  /nix/store/j1qq3iiblcbqnbxb7wdk9h2dv5b9w1j3-nix-source-salted-kqygyhfq6jwb.drv
building '/nix/store/is14bfirqsj4416286jw5cjkm81ypkfg-nix-source-salted-cfcrgsb53gfi.drv'...
building '/nix/store/j1qq3iiblcbqnbxb7wdk9h2dv5b9w1j3-nix-source-salted-kqygyhfq6jwb.drv'...
exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/g0v40l01ry6lmaj8sqd3y9yj61ifg37d-nix-source-salted-cfcrgsb53gfi
exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/k257vd7j3ma5fmp7rq7qcwr05mz4pqp8-nix-source-salted-kqygyhfq6jwb
Initialized empty Git repository in /nix/store/g0v40l01ry6lmaj8sqd3y9yj61ifg37d-nix-source-salted-cfcrgsb53gfi/.git/
Initialized empty Git repository in /nix/store/k257vd7j3ma5fmp7rq7qcwr05mz4pqp8-nix-source-salted-kqygyhfq6jwb/.git/
fatal: invalid refspec '+refs/tags/2.3.15^{}'
fatal: invalid refspec '+refs/tags/2.3.15^{}'
remote: Enumerating objects: 61, done.
remote: Counting objects: 100% (61/61), done.
remote: Compressing objects: 100% (43/43), done.
remote: Total 61 (delta 0), reused 37 (delta 0), pack-reused 0
Receiving objects: 100% (61/61), 23.94 KiB | 7.98 MiB/s, done.
remote: Enumerating objects: 777, done.
remote: Counting objects: 100% (777/777), done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
remote: Compressing objects: 100% (648/648), done.
remote: Total 777 (delta 30), reused 329 (delta 13), pack-reused 0
Receiving objects: 100% (777/777), 1013.30 KiB | 9.84 MiB/s, done.
Resolving deltas: 100% (30/30), done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -> FETCH_HEAD
remote: Enumerating objects: 530, done.
Switched to a new branch 'fetchgit'
remote: Counting objects: 100% (530/530), done.
remote: Compressing objects: 100% (430/430), done.
remote: Total 530 (delta 7), reused 246 (delta 2), pack-reused 0
Receiving objects: 100% (530/530), 617.49 KiB | 9.08 MiB/s, done.
Resolving deltas: 100% (7/7), done.
Switched to a new branch 'fetchgit'
removing `.git'...
removing `.git'...
error: hash mismatch in fixed-output derivation '/nix/store/is14bfirqsj4416286jw5cjkm81ypkfg-nix-source-salted-cfcrgsb53gfi.drv':
         specified: sha256-FknO6C/PSnMPfhUqObD4vsW4PhkwdmPa9blNzcNvJQ4=
            got:    sha256-g1PHGTWgAcd/+sXHo1o6AjVWCvC6HiocOfMbMh873LQ=
```

PR incoming.
