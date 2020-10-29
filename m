From: "braunse" <braunse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: refactor to avoid python2 dependency
Date: Thu, 29 Oct 2020 07:49:12 +0000
Message-ID: <101978.c718443032@nixpkgs.nixlore.dev>
In-Reply-To: <101978@nixpkgs.nixlore.dev>
References: <101978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101978#issuecomment-718443032
X-GitHub-Login: braunse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it again on a freshly installed NixOS 20.09 VM, and could not reproduce @SuperSandro2000's problem.

Logs:
```
[seb@alfons-nixdev:~/dev/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 101978"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/101978/head:refs/nixpkgs-review/1
$ git worktree add /home/seb/.cache/nixpkgs-review/pr-101978-1/nixpkgs df6068e934ad2ea8db02609c335b23ac96c3d286
Preparing worktree (detached HEAD df6068e934a)
Updating files: 100% (23069/23069), done.
HEAD is now at df6068e934a Merge pull request #101985 from rnhmjoj/monero
$ git merge --no-commit aa8525a8ec73d832b0f7b2f1a0f0fe0d670c2f0d
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/seb/.cache/nixpkgs-review/pr-101978-1/build.nix
[7 built, 558 copied (1807.6 MiB), 397.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/101978
1 package marked as broken and skipped:
kiwix

6 packages built:
aria persepolis python37Packages.aria2p python38Packages.aria2p uget uget-integrator

[0.0 MiB DL]
$ nix-shell /home/seb/.cache/nixpkgs-review/pr-101978-1/shell.nix
these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/82bsy6f0bz7avmy8y62j0z2dnxgi8pxw-bash-interactive-4.4-p23-doc
  /nix/store/b6mp5xw5pjr3bsmk3fphkyxw73vc806j-bash-interactive-4.4-p23-info
  /nix/store/hfvjs6abgzadrv9f387v1ip5mr206jh9-bash-interactive-4.4-p23-dev
  /nix/store/xpmrr7kyzlbny0540kzd1vlqsca69y13-bash-interactive-4.4-p23-man
copying path '/nix/store/82bsy6f0bz7avmy8y62j0z2dnxgi8pxw-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/xpmrr7kyzlbny0540kzd1vlqsca69y13-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/hfvjs6abgzadrv9f387v1ip5mr206jh9-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b6mp5xw5pjr3bsmk3fphkyxw73vc806j-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-101978-1]$ aria2
aria2c  aria2p  

[nix-shell:~/.cache/nixpkgs-review/pr-101978-1]$ aria2c http://google.com

10/29 08:45:40 [NOTICE] Downloading 1 item(s)

10/29 08:45:40 [NOTICE] CUID#7 - Redirecting to http://www.google.com/

10/29 08:45:40 [NOTICE] Download complete: /home/seb/.cache/nixpkgs-review/pr-101978-1/index.html

Download Results:
gid   |stat|avg speed  |path/URI
======+====+===========+=======================================================
18ab42|OK  |    71KiB/s|/home/seb/.cache/nixpkgs-review/pr-101978-1/index.html

Status Legend:
(OK):download completed.

[nix-shell:~/.cache/nixpkgs-review/pr-101978-1]$ exit
$ git worktree prune
```
