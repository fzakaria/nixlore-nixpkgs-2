From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.entrypoint2: 0.2.1 -> 0.2.3
Date: Fri, 16 Oct 2020 01:35:51 +0000
Message-ID: <100656.r509955165@nixpkgs.nixlore.dev>
In-Reply-To: <100656@nixpkgs.nixlore.dev>
References: <100656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100656#pullrequestreview-509955165
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ nix-build -A python37Packages.entrypoint2 https://github.com/r-ryantm/nixpkgs/archive/2eaf3206e9bf6082d50672347ac33c7bba395d0e.tar.gz
unpacking 'https://github.com/r-ryantm/nixpkgs/archive/2eaf3206e9bf6082d50672347ac33c7bba395d0e.tar.gz'...
/nix/store/c8ly9mx946lsi94dp2chli34ipfw17cb-python3.7-entrypoint2-0.2.3
```
nixpkgs-review pr 100656
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/100656/head:refs/nixpkgs-review/1
remote: Enumerating objects: 475, done.
remote: Counting objects: 100% (475/475), done.
remote: Compressing objects: 100% (32/32), done.
remote: Total 763 (delta 446), reused 464 (delta 440), pack-reused 288
Receiving objects: 100% (763/763), 775.78 KiB | 6.93 MiB/s, done.
Resolving deltas: 100% (547/547), completed with 208 local objects.
From https://github.com/NixOS/nixpkgs
 + 2450fe820bf...c4679aac6f1 master                -> refs/nixpkgs-review/0  (forced update)
 + 768a38a3475...2eaf3206e9b refs/pull/100656/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/austin/.cache/nixpkgs-review/pr-100656/nixpkgs c4679aac6f13c39fc73a49aac0ffc8b7c1177798
Preparing worktree (detached HEAD c4679aac6f1)
Updating files: 100% (22950/22950), done.
HEAD is now at c4679aac6f1 Merge pull request #96698 from KAction/snooze
$ git merge --no-commit 2eaf3206e9bf6082d50672347ac33c7bba395d0e
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/austin/.cache/nixpkgs-review/pr-100656/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[8 built, 179 copied (556.3 MiB), 116.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/100656
6 packages built:
python27Packages.entrypoint2 python27Packages.pyscreenshot python37Packages.entrypoint2 python37Packages.pyscreenshot python38Packages.entrypoint2 python38Packages.pyscreenshot

$ nix-shell /home/austin/.cache/nixpkgs-review/pr-100656/shell.nix
these paths will be fetched (1.51 MiB download, 8.27 MiB unpacked):
  /nix/store/6h0xx5d8wwl8zf7g4x2sjl0q4hr3nnb4-bash-interactive-4.4-p23
  /nix/store/82bsy6f0bz7avmy8y62j0z2dnxgi8pxw-bash-interactive-4.4-p23-doc
  /nix/store/b6mp5xw5pjr3bsmk3fphkyxw73vc806j-bash-interactive-4.4-p23-info
  /nix/store/hfvjs6abgzadrv9f387v1ip5mr206jh9-bash-interactive-4.4-p23-dev
  /nix/store/jmic943n8akshkvf0ld7gc92d1bi6pzb-readline-7.0p5
  /nix/store/xpmrr7kyzlbny0540kzd1vlqsca69y13-bash-interactive-4.4-p23-man
copying path '/nix/store/82bsy6f0bz7avmy8y62j0z2dnxgi8pxw-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/b6mp5xw5pjr3bsmk3fphkyxw73vc806j-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/xpmrr7kyzlbny0540kzd1vlqsca69y13-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/jmic943n8akshkvf0ld7gc92d1bi6pzb-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/6h0xx5d8wwl8zf7g4x2sjl0q4hr3nnb4-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/hfvjs6abgzadrv9f387v1ip5mr206jh9-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
```

Reviewed-by: austinbutler <austinbutler@users.noreply.github.com>
