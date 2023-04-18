From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Tue, 18 Apr 2023 08:15:46 +0000
Message-ID: <226734.r1389542536@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#pullrequestreview-1389542536
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 226734` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- onnxruntime
- onnxruntime.dev
- onnxruntime.dist

<summar>`nixpkgs-review pr` output:
> $ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/226734/head:refs/nixpkgs-review/1
> remote: Enumerating objects: 21, done.
> remote: Counting objects: 100% (21/21), done.
> remote: Compressing objects: 100% (17/17), done.
> remote: Total 21 (delta 7), reused 9 (delta 2), pack-reused 0
> Unpacking objects: 100% (21/21), 98.32 KiB | 1.31 MiB/s, done.
> From https://github.com/NixOS/nixpkgs
>    0fd3aa791d2..9eb1b6acf1e  master                -> refs/nixpkgs-review/0
>  + 7cddde92187...be8f9af855e refs/pull/226734/head -> refs/nixpkgs-review/1  (forced update)
> $ git worktree add /Users/yamashita/.cache/nixpkgs-review/pr-226734/nixpkgs 9eb1b6acf1e9bf44763c3caabed7c5af489c63f6
> Preparing worktree (detached HEAD 9eb1b6acf1e)
> Updating files: 100% (34561/34561), done.
> HEAD is now at 9eb1b6acf1e Merge pull request #226786 from r-ryantm/auto-update/exportarr
> $ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f /Users/yamashita/.cache/nixpkgs-review/pr-226734/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
> $ git merge --no-commit --no-ff be8f9af855ef20e93b4b22c1d73519626623162c
> Auto-merging pkgs/top-level/all-packages.nix
> Automatic merge went well; stopped before committing as requested
> $ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f /Users/yamashita/.cache/nixpkgs-review/pr-226734/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
> 1 package updated:
> onnxruntime (1.13.1 → 1.14.1)
>
> $ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation -f /Users/yamashita/.cache/nixpkgs-review/pr-226734/build.nix
> error: hash mismatch in fixed-output derivation '/nix/store/jll6r5lvsy3bc9wmxbz7k643fykian8m-source.drv':
>          specified: sha256-6LG2Q9QSQBG6oynBkgdtXBsUra6LXPOZWR6i0dPMdeY=
>             got:    sha256-LVLEn+e7c8013pwiLzJiiIObyrlbBHYaioO/SWbItPQ=
> error: 1 dependencies of derivation '/nix/store/aw64zwxwqski1gij4c52h43n0xxzbyxw-onnxruntime-1.14.1.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/l6p33rm26164bfyjrpw4r4cwabgiqyg2-review-shell.drv' failed to build
>
> Link to currently reviewing PR:
> https://github.com/NixOS/nixpkgs/pull/226734
>
> 3 packages failed to build:
> onnxruntime onnxruntime.dev onnxruntime.dist
>
> error: build log of '/nix/store/aw64zwxwqski1gij4c52h43n0xxzbyxw-onnxruntime-1.14.1.drv!*' is not available
> error: build log of '/nix/store/9f2dk9h7rjcf82fxz76fnb3xamiw5jgx-onnxruntime-1.14.1' is not available
> error: build log of '/nix/store/aw64zwxwqski1gij4c52h43n0xxzbyxw-onnxruntime-1.14.1.drv!*' is not available
> error: build log of '/nix/store/d7sl1sasbmk0f5sbid14vf0gk6h7hvv3-onnxruntime-1.14.1-dev' is not available
> error: build log of '/nix/store/aw64zwxwqski1gij4c52h43n0xxzbyxw-onnxruntime-1.14.1.drv!*' is not available
> error: build log of '/nix/store/8j6prfm74vylwn06xm7k13pzh05lc62c-onnxruntime-1.14.1-dist' is not available
