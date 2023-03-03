From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3.pkgs: Migrate fetchers to use hash
Date: Fri, 03 Mar 2023 02:29:06 +0000
Message-ID: <219276.c1452863067@nixpkgs.nixlore.dev>
In-Reply-To: <219276@nixpkgs.nixlore.dev>
References: <219276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219276#issuecomment-1452863067
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nixpkgs-review pr 219276
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs python-updates:refs/nixpkgs-review/0 pull/219276/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 + f1501ab5af0d...14e02069b026 refs/pull/219276/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/hexa/.cache/nixpkgs-review/pr-219276-3/nixpkgs cc4e1c29d6754a7dd53aeae8541786751c77a8a4
Preparing worktree (detached HEAD cc4e1c29d675)
Updating files: 100% (33797/33797), done.
HEAD is now at cc4e1c29d675 python310Packages.clevercsv: remove superfluous postPatch
$ nix-env --option system x86_64-linux -f /home/hexa/.cache/nixpkgs-review/pr-219276-3/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 14e02069b02630ee49427f7c9344766a75932edb
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/hexa/.cache/nixpkgs-review/pr-219276-3/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/219276

$ /nix/store/0g2czg46n8r0n1n7asykjwbk3cv3wc0c-nix-2.13.2/bin/nix-shell /home/hexa/.cache/nixpkgs-review/pr-219276-3/shell.nix
```

```
❯ ./maintainers/scripts/rebuild-amount.sh origin/python-updates
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
      3 x86_64-linux
```

Whatever those three rebuilds are supposed to be.
