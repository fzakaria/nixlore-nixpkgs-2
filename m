From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-buildx: 0.6.1 -> 0.6.2
Date: Thu, 26 Aug 2021 14:39:39 +0000
Message-ID: <135120.c906472546@nixpkgs.nixlore.dev>
In-Reply-To: <135120@nixpkgs.nixlore.dev>
References: <135120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135120#issuecomment-906472546
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And here is the output of nixpkgs-review

```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/135120/head:refs/nixpkgs-review/1
remote: Enumerating objects: 3958, done.
remote: Counting objects: 100% (1943/1943), done.
remote: Compressing objects: 100% (12/12), done.
remote: Total 3958 (delta 1934), reused 1936 (delta 1931), pack-reused 2015
Receiving objects: 100% (3958/3958), 2.61 MiB | 2.60 MiB/s, done.
Resolving deltas: 100% (2598/2598), completed with 689 local objects.
From https://github.com/NixOS/nixpkgs
   6f8d57aca77..cdf0aa29071  master                -> refs/nixpkgs-review/0
 + 2cd322f1ba0...6745446b714 refs/pull/135120/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/alice/.cache/nixpkgs-review/pr-135120/nixpkgs cdf0aa2907191997fb8c3009fb343e6be47a4da2
Preparing worktree (detached HEAD cdf0aa29071)
Updating files: 100% (27508/27508), done.
HEAD is now at cdf0aa29071 Merge pull request #135794 from shlevy/composeManyFlakeCompat
$ git merge --no-commit --no-ff 6745446b7145edbf5751a7ba0391e296f2b4826b
Already up to date.
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/alice/.cache/nixpkgs-review/pr-135120/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/prvjzkky24477ww2lc917m85vhi3zckp-source.drv':
         specified: sha256-HaQJAVH8N5wZ7G/LcmGYz3Hph0/pHfEY3KObv18K1qg=
            got:    sha256-X/oTL/CfMunGcS3HDoH/g1gZcJWnVU93OkcGC36KuA4=
error: 1 dependencies of derivation '/nix/store/8cibgbkhjjynk940kzlhfyqqv33f80h7-docker-buildx-0.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/60f80jbzg9mklxnnmh6r98vj2v7wc4r4-docker-20.10.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fszq9qibv8y0pfqq10nw05lf2wdr59lr-docker-20.10.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1dyba4l5vi34jipkb9a5z3bv8blcdx0y-charliecloud-0.24.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c8syl9591vrfwjp1r5pnkbblisr5hfcm-docker-gc-b0cc52aa3da2e2ac0080794e0be6e674b1f063fc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rzr1ry8vn42rbavyb32zrbf47s44gdgx-fn-0.6.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ny2hny11mk7jdhzx8l2wjngn82kpjvk6-grype-0.17.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p5jlsjnlqa4inq9012wg1vk50av82fp4-isolated_container_runtime_path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/34mg30x9rjvibi045jmj648a40vl66nb-pipework-2017-08-22.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n32vg041gnxsq52w01kmsvsjm5vc2mmb-nvidia-container-runtime-3.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ciwb6jgp3kdx125pq09x8fbgih1nqyzp-nvidia-container-toolkit-1.3.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/g4jnqfi6kzwfjv9f7f6g398xcncmn9jb-nvidia-docker.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w0c3bxhx44rja9pgvplsb18p5gljkp5m-out-of-tree-1.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g468pzb2rlvdklzxmigb3rshfb8y3na8-python3.9-jupyter-repo2docker-2021.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cwars7kcf54325kkic6v1vc9r5hi904n-python3.8-jupyter-repo2docker-2021.3.0.drv' failed to build
error: 12 dependencies of derivation '/nix/store/04yzqzrlvng115yvyjfsnzy8l5z2iyd0-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/135120

12 packages failed to build:
charliecloud docker docker-buildx docker-client docker-gc fn-cli grype nvidia-docker out-of-tree pipework python38Packages.jupyter-repo2docker python39Packages.jupyter-repo2docker

error: build log of '/nix/store/1dyba4l5vi34jipkb9a5z3bv8blcdx0y-charliecloud-0.24.drv' is not available
error: build log of '/nix/store/25yjqdrlqbp44jx50nnfn7bh8kv9anif-charliecloud-0.24' is not available
error: build log of '/nix/store/60f80jbzg9mklxnnmh6r98vj2v7wc4r4-docker-20.10.8.drv' is not available
error: build log of '/nix/store/vyvgky942yphlwcb4n9x5yvrbj7jv4ly-docker-20.10.8' is not available
error: build log of '/nix/store/8cibgbkhjjynk940kzlhfyqqv33f80h7-docker-buildx-0.6.2.drv' is not available
error: build log of '/nix/store/krjnr74v5abbsmka5a1qdvjfrv6i2jw2-docker-buildx-0.6.2' is not available
error: build log of '/nix/store/fszq9qibv8y0pfqq10nw05lf2wdr59lr-docker-20.10.8.drv' is not available
error: build log of '/nix/store/kd4is53h9lbm6hmh1p86464jn8hiqqg9-docker-20.10.8' is not available
error: build log of '/nix/store/c8syl9591vrfwjp1r5pnkbblisr5hfcm-docker-gc-b0cc52aa3da2e2ac0080794e0be6e674b1f063fc.drv' is not available
error: build log of '/nix/store/dx5nrzsjbn0zb39bcxpssl1qp4s77avh-docker-gc-b0cc52aa3da2e2ac0080794e0be6e674b1f063fc' is not available
error: build log of '/nix/store/rzr1ry8vn42rbavyb32zrbf47s44gdgx-fn-0.6.8.drv' is not available
error: build log of '/nix/store/20vnpzi6gljywgbm7s3xgxn22q6w9x1z-fn-0.6.8' is not available
error: build log of '/nix/store/ny2hny11mk7jdhzx8l2wjngn82kpjvk6-grype-0.17.0.drv' is not available
error: build log of '/nix/store/v3pmw3vknghs2qnq1vxd5ard0yyq2lq9-grype-0.17.0' is not available
error: build log of '/nix/store/g4jnqfi6kzwfjv9f7f6g398xcncmn9jb-nvidia-docker.drv' is not available
error: build log of '/nix/store/f71247xcfpkhf0mf09vir6kjl24r97np-nvidia-docker' is not available
error: build log of '/nix/store/w0c3bxhx44rja9pgvplsb18p5gljkp5m-out-of-tree-1.4.0.drv' is not available
error: build log of '/nix/store/0hsmd6l1sxrd0sig221k3p3xaghiph0i-out-of-tree-1.4.0' is not available
error: build log of '/nix/store/34mg30x9rjvibi045jmj648a40vl66nb-pipework-2017-08-22.drv' is not available
error: build log of '/nix/store/mvcsy1py62fzpfm82fnzyxlbmba77ypv-pipework-2017-08-22' is not available
error: build log of '/nix/store/cwars7kcf54325kkic6v1vc9r5hi904n-python3.8-jupyter-repo2docker-2021.3.0.drv' is not available
error: build log of '/nix/store/xzq5dgmqwpvgfjwqrmsjclg5ymarx7l2-python3.8-jupyter-repo2docker-2021.3.0' is not available
error: build log of '/nix/store/g468pzb2rlvdklzxmigb3rshfb8y3na8-python3.9-jupyter-repo2docker-2021.3.0.drv' is not available
error: build log of '/nix/store/b45w2d7hmn4b63cs7h135mjplvzlk2ip-python3.9-jupyter-repo2docker-2021.3.0' is not available
```
