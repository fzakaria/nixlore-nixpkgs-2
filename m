From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wineStable: 6.0.2 -> 7.0 / wine{Unstable,Staging}: 7.0-rc6 -> 7.0
Date: Sun, 23 Jan 2022 21:12:26 +0000
Message-ID: <155529.c1019568506@nixpkgs.nixlore.dev>
In-Reply-To: <155529@nixpkgs.nixlore.dev>
References: <155529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155529#issuecomment-1019568506
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, nothing hints at a cause
```
› nixpkgs-review pr 155529 --post-result
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/155529/head:refs/nixpkgs-review/1
remote: Enumerating objects: 4741, done.
remote: Counting objects: 100% (2071/2071), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 4741 (delta 2066), reused 2066 (delta 2066), pack-reused 2670
Receiving objects: 100% (4741/4741), 7.08 MiB | 1.21 MiB/s, done.
Resolving deltas: 100% (3265/3265), completed with 652 local objects.
From https://github.com/NixOS/nixpkgs
   e098427f750..26b9c9800a1  master     -> refs/nixpkgs-review/0
$ git worktree add /home/mihai/.local/cache/nixpkgs-review/pr-155529-1/nixpkgs 26b9c9800a1c570c43801fec2a9aa0f87d1801b3
Preparing worktree (detached HEAD 26b9c9800a1)
Updating files: 100% (29388/29388), done.
HEAD is now at 26b9c9800a1 Merge pull request #153529 from dmacvicar/patch-1
$ git merge --no-commit --no-ff abe5804eff8efae2fcec83f6b1ba9f5ab108d4b7
Already up to date.
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/mihai/.local/cache/nixpkgs-review/pr-155529-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/155529

3 packages marked as broken and skipped:
lutris lutris-free lutris-unwrapped

24 packages built:
bottles grapejuice pipelight playonlinux q4wine winbox wine wine-staging wine64 wine64Packages.base winePackages.fonts wine64Packages.minimal wine64Packages.staging wine64Packages.stagingFull winePackages.base winePackages.minimal winePackages.staging wineWowPackages.base wineWowPackages.full wineWowPackages.minimal wineWowPackages.staging wineWowPackages.stagingFull yabridge yabridgectl

Posting result comment on https://github.com/NixOS/nixpkgs/pull/155529
$ nix-shell /home/mihai/.local/cache/nixpkgs-review/pr-155529-1/shell.nix
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev
copying path '/nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
```
