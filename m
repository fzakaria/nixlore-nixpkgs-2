From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] R: 4.2.2 -> 4.2.3
Date: Fri, 17 Mar 2023 07:51:44 +0000
Message-ID: <221546.c1473314459@nixpkgs.nixlore.dev>
In-Reply-To: <221546@nixpkgs.nixlore.dev>
References: <221546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221546#issuecomment-1473314459
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo It seems to build fine for me.

```
[genghiz@Voyager ~/Workspace/nixpkgs]% nixpkgs-review pr -p python310Packages.radian 221546
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/221546/head:refs/nixpkgs-review/1
$ git worktree add /home/genghiz/.cache/nixpkgs-review/pr-221546-2/nixpkgs f6e067692dd122e3d4481b34c9de7f0d4c235141
Preparing worktree (detached HEAD f6e067692dd)
Updating files: 100% (34001/34001), done.
HEAD is now at f6e067692dd Merge pull request #119362 from xworld21/texlive-combine-fix-buildenv
$ git merge --no-commit --no-ff a10887cb3fd7087c006b91197b6eb2b8730eebeb
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/genghiz/.cache/nixpkgs-review/pr-221546-2/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/221546

1 package built:
python310Packages.radian

$ /nix/store/znn8hhrmr3vy06vi80ffwj74rsn5d9af-nix-2.11.1/bin/nix-shell /home/genghiz/.cache/nixpkgs-review/pr-221546-2/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-221546-2]$ which radian
/nix/store/0721kc28c9r8v0pdabjycgrqi9p80vml-python3.10-radian-0.6.4/bin/radian

[nix-shell:~/.cache/nixpkgs-review/pr-221546-2]$ radian
R version 4.2.3 (2023-03-15) -- "Shortstop Beagle"
Platform: x86_64-pc-linux-gnu (64-bit)

r$> q()

[nix-shell:~/.cache/nixpkgs-review/pr-221546-2]$ exit
exit
$ git worktree prune
[genghiz@Voyager ~/Workspace/nixpkgs]% nixpkgs-review pr -p python311Packages.radian 221546
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/221546/head:refs/nixpkgs-review/1
$ git worktree add /home/genghiz/.cache/nixpkgs-review/pr-221546-3/nixpkgs f6e067692dd122e3d4481b34c9de7f0d4c235141
Preparing worktree (detached HEAD f6e067692dd)
Updating files: 100% (34001/34001), done.
HEAD is now at f6e067692dd Merge pull request #119362 from xworld21/texlive-combine-fix-buildenv
$ git merge --no-commit --no-ff a10887cb3fd7087c006b91197b6eb2b8730eebeb
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/genghiz/.cache/nixpkgs-review/pr-221546-3/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/221546

1 package built:
python311Packages.radian

$ /nix/store/znn8hhrmr3vy06vi80ffwj74rsn5d9af-nix-2.11.1/bin/nix-shell /home/genghiz/.cache/nixpkgs-review/pr-221546-3/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-221546-3]$ radian
R version 4.2.3 (2023-03-15) -- "Shortstop Beagle"
Platform: x86_64-pc-linux-gnu (64-bit)

r$> q()

[nix-shell:~/.cache/nixpkgs-review/pr-221546-3]$ exit
exit
$ git worktree prune
```
