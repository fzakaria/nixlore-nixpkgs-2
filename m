From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update android studio
Date: Sun, 27 Aug 2023 19:40:44 +0000
Message-ID: <251840.c1694744994@nixpkgs.nixlore.dev>
In-Reply-To: <251840@nixpkgs.nixlore.dev>
References: <251840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251840#issuecomment-1694744994
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Todo:

- [x] Update the hashes
- [x] Test build result:
    - > ❯ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 10, done.
remote: Counting objects: 100% (10/10), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 10 (delta 2), reused 6 (delta 2), pack-reused 0
Unpacking objects: 100% (10/10), 8.99 KiB | 4.50 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   3fabe187426a..0c556fceb816  master     -> refs/nixpkgs-review/0
$ git worktree add /home/daneov/.cache/nixpkgs-review/rev-1c7fe3d70399ca7e78dfc092931294b2e732b007/nixpkgs 0c556fceb816a7bd6b5119afff5d2a90ab4e74f4
Preparing worktree (detached HEAD 0c556fceb816)
Updating files: 100% (36886/36886), done.
HEAD is now at 0c556fceb816 Merge pull request #251821 from marsam/update-flexget
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/daneov/.cache/nixpkgs-review/rev-1c7fe3d70399ca7e78dfc092931294b2e732b007/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 1c7fe3d70399ca7e78dfc092931294b2e732b007
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/daneov/.cache/nixpkgs-review/rev-1c7fe3d70399ca7e78dfc092931294b2e732b007/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
4 packages updated:
androidStudioPackages.beta (2022.3.1.17 → 2023.1.1.17) androidStudioPackages.canary (2023.1.1.14 → 2023.2.1.1) androidStudioPackages.dev (2023.1.1.14 → 2023.2.1.1) android-studio (2022.3.1.18 → 2022.3.1.19)
$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/daneov/.cache/nixpkgs-review/rev-1c7fe3d70399ca7e78dfc092931294b2e732b007/build.nix
4 packages built:
android-studio androidStudioPackages.beta androidStudioPackages.canary androidStudioPackages.dev
$ /nix/store/8vk4w1fiy2lr84xqkaqi0rjlw2s7882h-nix-2.13.5/bin/nix-shell /home/daneov/.cache/nixpkgs-review/rev-1c7fe3d70399ca7e78dfc092931294b2e732b007/shell.nix
