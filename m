From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-11-24 -> 2021-11-25
Date: Fri, 26 Nov 2021 02:58:58 +0000
Message-ID: <147447.c979651538@nixpkgs.nixlore.dev>
In-Reply-To: <147447@nixpkgs.nixlore.dev>
References: <147447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147447#issuecomment-979651538
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds but I got

```
[... nixpkgs]$ nixpkgs-review pr 147447
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/147447/head:refs/nixpkgs-review/1
$ git worktree add /home/alice/.cache/nixpkgs-review/pr-147447-1/nixpkgs 05eb63cfd4d2959fbe193e0684dbfc07ff648f2d
Preparing worktree (detached HEAD 05eb63cfd4d2)
Updating files: 100% (29019/29019), done.
HEAD is now at 05eb63cfd4d2 Merge pull request #147432 from qowoz/delta
$ git merge --no-commit --no-ff 133406d085953796f11b84622f87a949b56730a9
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/alice/.cache/nixpkgs-review/pr-147447-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/147447

1 package built:
exploitdb

error: build log of '/nix/store/lja704yxzsv0xj2nvkfpx8bzv1j683p7-exploitdb-2021-11-25.drv' is not available
$ nix-shell /home/alice/.cache/nixpkgs-review/pr-147447-1/shell.nix

```

so I want someone to run `nixpkgs-review` to verify that this error does not occur.
