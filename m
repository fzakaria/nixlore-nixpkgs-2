From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: don't fetch everything when given a hash
Date: Thu, 03 Feb 2022 21:11:33 +0000
Message-ID: <130040.c1029405987@nixpkgs.nixlore.dev>
In-Reply-To: <130040@nixpkgs.nixlore.dev>
References: <130040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130040#issuecomment-1029405987
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

11df41199ba8a1497d8530dbf478ef10147a93bb changes the hash of some fetches, causing hash-mismatch failures.

Example affected package: `python3Packages.brotli`


Before this change:
```
$ nix-build --option substitute false . -A python3Packages.brotli.src
this derivation will be built:
  /nix/store/xmvxd0h7ca3cwpnjciv21m4rxllwvx7v-source.drv
building '/nix/store/xmvxd0h7ca3cwpnjciv21m4rxllwvx7v-source.drv'...
exporting https://github.com/google/brotli.git (rev v1.0.9) into /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source
Initialized empty Git repository in /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/
remote: Enumerating objects: 6539, done.
remote: Counting objects: 100% (460/460), done.
remote: Compressing objects: 100% (286/286), done.
remote: Total 6539 (delta 225), reused 319 (delta 159), pack-reused 6079
Receiving objects: 100% (6539/6539), 39.19 MiB | 10.45 MiB/s, done.
Resolving deltas: 100% (4138/4138), done.
From https://github.com/google/brotli
 * [new branch]      custom-dictionary -> origin/custom-dictionary
 * [new branch]      master            -> origin/master
 * [new branch]      recompression     -> origin/recompression
 * [new branch]      shared_static     -> origin/shared_static
 * [new branch]      upd09b            -> origin/upd09b
 * [new branch]      v1.0              -> origin/v1.0
 * [new tag]         v0.1.0            -> v0.1.0
 * [new tag]         v0.2.0            -> v0.2.0
 * [new tag]         v0.3.0            -> v0.3.0
 * [new tag]         v0.4.0            -> v0.4.0
 * [new tag]         v0.5.2            -> v0.5.2
 * [new tag]         v0.6.0            -> v0.6.0
 * [new tag]         v1.0.0            -> v1.0.0
 * [new tag]         v1.0.1            -> v1.0.1
 * [new tag]         v1.0.2            -> v1.0.2
 * [new tag]         v1.0.3            -> v1.0.3
 * [new tag]         v1.0.4            -> v1.0.4
 * [new tag]         v1.0.5            -> v1.0.5
 * [new tag]         v1.0.6            -> v1.0.6
 * [new tag]         v1.0.7            -> v1.0.7
 * [new tag]         v1.0.8            -> v1.0.8
 * [new tag]         v1.0.9            -> v1.0.9
Switched to a new branch 'fetchgit'
Deleted remote-tracking branch origin/custom-dictionary (was 5244106).
Deleted remote-tracking branch origin/master (was f4153a0).
Deleted remote-tracking branch origin/recompression (was 0c5603e).
Deleted remote-tracking branch origin/shared_static (was fb139e4).
Deleted remote-tracking branch origin/upd09b (was a05a6a0).
Deleted remote-tracking branch origin/v1.0 (was c6333e1).
Enumerating objects: 5990, done.
Counting objects: 100% (5990/5990), done.
Compressing objects: 100% (5848/5848), done.
Writing objects: 100% (5990/5990), done.
Total 5990 (delta 4028), reused 1567 (delta 0), pack-reused 0
Enumerating objects: 5990, done.
Nothing new to pack.
/nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source
```

After this change:
```
$ nix-build --option substitute false . -A python3Packages.brotli.src
this derivation will be built:
  /nix/store/hxf6y3fsbmriyc6mmsn5zbj0kl0dny91-source.drv
building '/nix/store/hxf6y3fsbmriyc6mmsn5zbj0kl0dny91-source.drv'...
exporting https://github.com/google/brotli.git (rev v1.0.9) into /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source
Initialized empty Git repository in /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/
remote: Enumerating objects: 377, done.
remote: Counting objects: 100% (377/377), done.
remote: Compressing objects: 100% (330/330), done.
remote: Total 377 (delta 28), reused 164 (delta 6), pack-reused 0
Receiving objects: 100% (377/377), 22.60 MiB | 10.66 MiB/s, done.
Resolving deltas: 100% (28/28), done.
From https://github.com/google/brotli
 * branch            e61745a6b7add50d380cfd7d3883dd6c62fc2c71 -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Enumerating objects: 377, done.
Counting objects: 100% (377/377), done.
Compressing objects: 100% (336/336), done.
Writing objects: 100% (377/377), done.
Total 377 (delta 28), reused 348 (delta 0), pack-reused 0
Enumerating objects: 377, done.
Nothing new to pack.
error: hash mismatch in fixed-output derivation '/nix/store/hxf6y3fsbmriyc6mmsn5zbj0kl0dny91-source.drv':
         specified: sha256-8CtCUt1UbK+QAv8Kk7tqesnBHiNvlNvjMQSfFHpOt+U=
            got:    sha256-AnhOM1mtiMf3ryly+jiTYOAGhyDSoDvjC3Fp+F4StEU=
```

Diff between `python3Packages.brotli.src`'s fetch result before and after this change:
```
$ diff -Nur /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source 
diff -Nur /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/info/refs /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/info/refs
--- /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/info/refs   1969-12-31 16:00:01.000000000 -0800
+++ /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/info/refs   1969-12-31 16:00:01.000000000 -0800
@@ -1,17 +1 @@
 e61745a6b7add50d380cfd7d3883dd6c62fc2c71       refs/heads/fetchgit
-d811b186c5037b434d56ddb831ceccdf5a954687       refs/tags/v0.1.0
-7f7a2fb48cec63c0459ec6b6e7260810bfb01819       refs/tags/v0.2.0
-98ed7a23a83d64133b0a36a884e489bffb0eb864       refs/tags/v0.3.0
-29d31d5921b0a2b323ac24e7f7d0cdc9a3c0dd08       refs/tags/v0.4.0
-66c14517cf8afcc1a1649a7833ac789366eb0b51       refs/tags/v0.5.2
-46c1a881b41bb638c76247558aa04b1591af3aa7       refs/tags/v0.6.0
-c60563591a9a86196f19987c81dde4384a088861       refs/tags/v1.0.0
-5b4769990dc14a2bd466d2599c946c5652cba4b2       refs/tags/v1.0.1
-0ad94eed00420bf1154cb16a289aa27efbb30c01       refs/tags/v1.0.2
-533843e3546cd24c8344eaa899c6b0b681c8d222       refs/tags/v1.0.3
-c6333e1e79fb62ea088443f192293f964409b04e       refs/tags/v1.0.4
-b601fe817bd3217cb144bbb380a43cae8e847388       refs/tags/v1.0.5
-6eba239a5bb553fd557b7d78f7da8f0059618b9e       refs/tags/v1.0.6
-d6d98957ca8ccb1ef45922e978bb10efca0ea541       refs/tags/v1.0.7
-db361a0bb901d6a71c7cbf1370d97b3703482e3b       refs/tags/v1.0.8
-e61745a6b7add50d380cfd7d3883dd6c62fc2c71       refs/tags/v1.0.9
Binary files /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/objects/info/commit-graph and /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/objects/info/commit-graph differ
diff -Nur /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/objects/info/packs /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/objects/info/packs
--- /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/objects/info/packs  1969-12-31 16:00:01.000000000 -0800
+++ /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/objects/info/packs  1969-12-31 16:00:01.000000000 -0800
@@ -1,2 +1,2 @@
-P pack-fd16202a7e51865a14d05403d4684e1aa23a263c.pack
+P pack-6c928cc90e4d56875142dd7ee3f04ba1d9a25c5c.pack
 
Binary files /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/objects/pack/pack-6c928cc90e4d56875142dd7ee3f04ba1d9a25c5c.idx and /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/objects/pack/pack-6c928cc90e4d56875142dd7ee3f04ba1d9a25c5c.idx differ
Binary files /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/objects/pack/pack-6c928cc90e4d56875142dd7ee3f04ba1d9a25c5c.pack and /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/objects/pack/pack-6c928cc90e4d56875142dd7ee3f04ba1d9a25c5c.pack differ
Binary files /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/objects/pack/pack-fd16202a7e51865a14d05403d4684e1aa23a263c.idx and /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/objects/pack/pack-fd16202a7e51865a14d05403d4684e1aa23a263c.idx differ
Binary files /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/objects/pack/pack-fd16202a7e51865a14d05403d4684e1aa23a263c.pack and /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/objects/pack/pack-fd16202a7e51865a14d05403d4684e1aa23a263c.pack differ
diff -Nur /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/packed-refs /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/packed-refs
--- /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/packed-refs 1969-12-31 16:00:01.000000000 -0800
+++ /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/packed-refs 1969-12-31 16:00:01.000000000 -0800
@@ -1,18 +1,2 @@
 # pack-refs with: peeled fully-peeled sorted 
 e61745a6b7add50d380cfd7d3883dd6c62fc2c71 refs/heads/fetchgit
-d811b186c5037b434d56ddb831ceccdf5a954687 refs/tags/v0.1.0
-7f7a2fb48cec63c0459ec6b6e7260810bfb01819 refs/tags/v0.2.0
-98ed7a23a83d64133b0a36a884e489bffb0eb864 refs/tags/v0.3.0
-29d31d5921b0a2b323ac24e7f7d0cdc9a3c0dd08 refs/tags/v0.4.0
-66c14517cf8afcc1a1649a7833ac789366eb0b51 refs/tags/v0.5.2
-46c1a881b41bb638c76247558aa04b1591af3aa7 refs/tags/v0.6.0
-c60563591a9a86196f19987c81dde4384a088861 refs/tags/v1.0.0
-5b4769990dc14a2bd466d2599c946c5652cba4b2 refs/tags/v1.0.1
-0ad94eed00420bf1154cb16a289aa27efbb30c01 refs/tags/v1.0.2
-533843e3546cd24c8344eaa899c6b0b681c8d222 refs/tags/v1.0.3
-c6333e1e79fb62ea088443f192293f964409b04e refs/tags/v1.0.4
-b601fe817bd3217cb144bbb380a43cae8e847388 refs/tags/v1.0.5
-6eba239a5bb553fd557b7d78f7da8f0059618b9e refs/tags/v1.0.6
-d6d98957ca8ccb1ef45922e978bb10efca0ea541 refs/tags/v1.0.7
-db361a0bb901d6a71c7cbf1370d97b3703482e3b refs/tags/v1.0.8
-e61745a6b7add50d380cfd7d3883dd6c62fc2c71 refs/tags/v1.0.9
diff -Nur /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/shallow /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/shallow
--- /nix/store/hzmm1ws2xmhyl8j91whc9vjq03xn5dbw-source/.git/shallow     1969-12-31 16:00:00.000000000 -0800
+++ /nix/store/dh3mb74v22xv2nbfgz90r8j4dcvv7jnb-source/.git/shallow     1969-12-31 16:00:01.000000000 -0800
@@ -0,0 +1 @@
+e61745a6b7add50d380cfd7d3883dd6c62fc2c71
```

Seems like this is intentional and the thing to do is to go update the other packages' fetch hashes like https://github.com/NixOS/nixpkgs/pull/158043 ?
