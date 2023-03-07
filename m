From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-kms-plugin: init at 0.7.0
Date: Tue, 07 Mar 2023 14:50:44 +0000
Message-ID: <219900.c1458307261@nixpkgs.nixlore.dev>
In-Reply-To: <219900@nixpkgs.nixlore.dev>
References: <219900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219900#issuecomment-1458307261
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 219900` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- step-kms-plugin

nixpkgs-review build output
```

[nix-shell:~/ws/nixpkgs]$ nixpkgs-review pr 219900
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/219900/head:refs/nixpkgs-review/1
$ git worktree add /home/gabriel/.cache/nixpkgs-review/pr-219900-2/nixpkgs 5ae751c41b1b78090e4c311f43aa34792599e563
Preparing worktree (detached HEAD 5ae751c41b1)
Updating files: 100% (33832/33832), done.
HEAD is now at 5ae751c41b1 Merge pull request #219982 from kira-bruneau/fix-manual-emacs-packages
$ nix-env --option system x86_64-linux -f /home/gabriel/.cache/nixpkgs-review/pr-219900-2/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff c2ac54d2cb665c811612387c5dd9d0acfac0fb39
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/gabriel/.cache/nixpkgs-review/pr-219900-2/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package added:
step-kms-plugin (init at 0.7.0)

$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/gabriel/.cache/nixpkgs-review/pr-219900-2/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/4zhlzj05g5d65gjdx1waqiray80njhgp-step-kms-plugin-0.7.0-go-modules.drv':
         specified: sha256-Zd2rZez5vP9uL5dolGHO8FR0ARoYP78amcakK/lKtdc=
            got:    sha256-cwL88QuotUcC2dhKVWWZYjTqw5e9+kS0zhnzzVCzyDM=
error: 1 dependencies of derivation '/nix/store/l7vndxciq75g1q9hxas6zaa7n9xk7q4r-step-kms-plugin-0.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/68gvqmfh1rxlhb4m44d1pjc3xwlka1g2-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/219900

1 package failed to build:
step-kms-plugin

error: build log of '/nix/store/l7vndxciq75g1q9hxas6zaa7n9xk7q4r-step-kms-plugin-0.7.0.drv!*' is not available
error: build log of '/nix/store/4drjsi696dqap4nl0igzz4zqjzcmdynh-step-kms-plugin-0.7.0' is not available
$ /nix/store/nnznavnhyli08264apz6lanbjza48si1-nix-2.13.2/bin/nix-shell /home/gabriel/.cache/nixpkgs-review/pr-219900-2/shell.nix


```
