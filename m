From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-kms-plugin: init at 0.7.0
Date: Tue, 07 Mar 2023 03:36:11 +0000
Message-ID: <219900.c1457462476@nixpkgs.nixlore.dev>
In-Reply-To: <219900@nixpkgs.nixlore.dev>
References: <219900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219900#issuecomment-1457462476
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 219900` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- step-kms-plugin

nixpkgs-review output
```
[nix-shell:~/ws/nixpkgs]$ nixpkgs-review pr 219900
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/219900/head:refs/nixpkgs-review/1
remote: Enumerating objects: 9, done.
remote: Counting objects: 100% (9/9), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 9 (delta 2), reused 6 (delta 2), pack-reused 0
Unpacking objects: 100% (9/9), 17.37 KiB | 177.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 + 1694afe2370...14a5b27ca21 refs/pull/219900/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/gabriel/.cache/nixpkgs-review/pr-219900/nixpkgs f378cf8113cbfe99df5c4d48961ad385c3399db8
Preparing worktree (detached HEAD f378cf8113c)
Updating files: 100% (33831/33831), done.
HEAD is now at f378cf8113c Merge pull request #219908 from r-ryantm/auto-update/aws-c-io
$ git merge --no-commit --no-ff 14a5b27ca215aede93f29ff77f1d44c028e16ef6
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/gabriel/.cache/nixpkgs-review/pr-219900/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/gb1lzlha5vfwxnmkr9dgjq8chsclpp56-step-kms-plugin-0.6.1-go-modules.drv':
         specified: sha256-Z1hMZGRLiLlrYlyV4GBL+zCPJv+i/EcZPI07RinpY2Q=
            got:    sha256-AD3gxAtwWT85zQL4yuIbD/C5d5pW7+tRdxGs2S2RS5E=
error: 1 dependencies of derivation '/nix/store/9sgwyawswhcywmiq566004px9w144x5g-step-kms-plugin-0.6.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gml5r7s9c45f8qrx1s56mbw602b1f2r9-review-shell.drv' failed to build


```
