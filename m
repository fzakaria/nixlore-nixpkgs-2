From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: 1.2.174 -> 1.3.176
Date: Sun, 19 Mar 2023 11:03:59 +0000
Message-ID: <221933.c1475210009@nixpkgs.nixlore.dev>
In-Reply-To: <221933@nixpkgs.nixlore.dev>
References: <221933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221933#issuecomment-1475210009
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> λ nix-review pr 221933                                                                                                                                                master nixpkgs
> $ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/221933/head:refs/nixpkgs-review/1
> remote: Enumerating objects: 69, done.
> remote: Counting objects: 100% (52/52), done.
> remote: Compressing objects: 100% (31/31), done.
> remote: Total 69 (delta 37), reused 21 (delta 21), pack-reused 17
> Unpacking objects: 100% (69/69), 206.64 KiB | 1.41 MiB/s, done.
> From https://github.com/NixOS/nixpkgs
>    1283da924bc..f8ac00dd806  master     -> refs/nixpkgs-review/0
> $ git worktree add /home/benny/.cache/nixpkgs-review/pr-221933-2/nixpkgs f8ac00dd8060bb3d5b83c28e712f091116f15162
> Preparing worktree (detached HEAD f8ac00dd806)
> Updating files: 100% (34041/34041), done.
> HEAD is now at f8ac00dd806 Merge pull request #217634 from tehmatt/tehmatt-gdbgui
> $ git merge --no-commit --no-ff 3756776f1d167451343da095025df0d167721be6
> Automatic merge went well; stopped before committing as requested
> $ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/benny/.cache/nixpkgs-review/pr-221933-2/build.nix
> 
> Link to currently reviewing PR:
> https://github.com/NixOS/nixpkgs/pull/221933
> 
> 3 packages built:
> babashka bbin neil
> 
> error: build log of '/nix/store/hd95k2ifyqk5fcp85vkwls1nff5nwvqa-babashka-1.3.176.drv!*' is not available
> error: build log of '/nix/store/fprcwr6fnxrj98p0iv9lzlxx93d0ny8x-babashka-1.3.176' is not available
> ````
> 
> I'm able to run babashka, bbin and neil and they seem to work fine. So the error doesn't appear to be an issue.

This build log error is common for packages build with @r-ryantm bot and when nix-community is enabled.
