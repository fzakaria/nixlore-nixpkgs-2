From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zulu{13-20}: init; zulu11: 11.62.17 -> 11.66.15; zulu8: 8.68.0.19 -> 8.72.0.17
Date: Thu, 14 Sep 2023 15:33:27 +0000
Message-ID: <250144.c1719685202@nixpkgs.nixlore.dev>
In-Reply-To: <250144@nixpkgs.nixlore.dev>
References: <250144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250144#issuecomment-1719685202
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I tried the nixpkgs-review tool on this PR (never seen or used it before) and got the following: 

```
 nix run github:mic92/nixpkgs-review -- pr https://github.com/NixOS/nixpkgs/pull/250144
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/250144/head:refs/nixpkgs-review/1
remote: Enumerating objects: 2814, done.
remote: Counting objects: 100% (1970/1970), done.
remote: Compressing objects: 100% (84/84), done.
remote: Total 2814 (delta 1891), reused 1935 (delta 1883), pack-reused 844
Receiving objects: 100% (2814/2814), 3.06 MiB | 6.95 MiB/s, done.
Resolving deltas: 100% (2083/2083), completed with 926 local objects.
From https://github.com/NixOS/nixpkgs
   1a78023696b..b414f942e03  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/edude03/.cache/nixpkgs-review/pr-250144-4/nixpkgs b414f942e0379771422fd6e203a558ab7151eac5
Preparing worktree (detached HEAD b414f942e03)
Updating files: 100% (37176/37176), done.
HEAD is now at b414f942e03 doc: link, instead of just mentioning, Nix manual (#255126)
$ git merge --no-commit --no-ff 843430e78e23096817de24abef22ef00cc4bd41a
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/Users/edude03/.cache/nixpkgs-review/pr-250144-4/nixpkgs nixpkgs-overlays=/tmp/tmpoc30r6mw --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation -f /Users/edude03/.cache/nixpkgs-review/pr-250144-4/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/wx60pv3lmq8599wr0b0nw5917b7g2ryq-zulu11.66.15-ca-jdk11.0.20-macosx_aarch64.tar.gz.drv':
         specified: sha256-5bgcvYUiuCSibBCj9ZkN/2LBGtUcIlsmFAs7eloMv14=
            got:    sha256-djK8Kfikt9SSuT87x1p7YWMIlNuF0TZFYDWrKiTTiIU=
error: 1 dependencies of derivation '/nix/store/ixangxshm7bhghhq1qfrpxq5qkhgn16g-zulu-11.66.15.drv' failed to build
error: hash mismatch in fixed-output derivation '/nix/store/1bm10d9y4k05bvad0yz3z881nsvk9cn4-zulu20.32.11-ca-jdk20.0.2-macosx_aarch64.tar.gz.drv':
         specified: sha256-lJ5FabM1uQnqZgwtFfcRt/mHMz+4UwnvlifcdOmlbJs=
            got:    sha256-15uNZ6uMfSASV3QU2q2oA/jBk2PCHOfSjn1GY7/7qIY=
error: 1 dependencies of derivation '/nix/store/qs97346xsyxfw8craw87xpdsj4kgmsm8-zulu-20.32.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mgh6ph4vlglgz70syblqjv963k9s7yj8-davmail-6.1.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/gry6sg26nf6lr26r6pi8ykgg7i3lcv4r-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/250144

1 package marked as broken and skipped:
zulu17

3 packages failed to build:
davmail zulu zulu11

3 packages built:
zulu13 zulu15 zulu19

error: build log of '/nix/store/mgh6ph4vlglgz70syblqjv963k9s7yj8-davmail-6.1.0.drv^*' is not available
error: build log of '/nix/store/bms1snz2xq001am82rrp0r5dfw8i8dzs-davmail-6.1.0' is not available
error: build log of '/nix/store/qs97346xsyxfw8craw87xpdsj4kgmsm8-zulu-20.32.11.drv^*' is not available
error: build log of '/nix/store/9aj79rn6s894q8p80607ah064jkcd64p-zulu-20.32.11' is not available
error: build log of '/nix/store/ixangxshm7bhghhq1qfrpxq5qkhgn16g-zulu-11.66.15.drv^*' is not available
error: build log of '/nix/store/mdd9fr4wwpn788xhl218kghjj21wwzxj-zulu-11.66.15' is not available
error: cannot find flake 'flake:None' in the flake registries
$ /nix/store/gqf7zhkx1n6sijax727ycrm57ikrv3pc-nix-2.15.1/bin/nix-shell /Users/edude03/.cache/nixpkgs-review/pr-250144-4/shell.nix --nix-path nixpkgs=/Users/edude03/.cache/nixpkgs-review/pr-250144-4/nixpkgs nixpkgs-overlays=/tmp/tmpoc30r6mw
these 2 paths will be fetched (1.10 MiB download, 8.28 MiB unpacked):
  /nix/store/gqxzpx1x6c7hhjcvk2w44d1dd40nlhwk-bash-interactive-5.2-p15
  /nix/store/rba3cfa3aybqwmm044315rqjmddz5szx-readline-8.2p1
copying path '/nix/store/rba3cfa3aybqwmm044315rqjmddz5szx-readline-8.2p1' from 'https://cache.nixos.org'...
copying path '/nix/store/gqxzpx1x6c7hhjcvk2w44d1dd40nlhwk-bash-interactive-5.2-p15' from 'https://cache.nixos.org'....
```
