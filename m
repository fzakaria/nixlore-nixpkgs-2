From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Sat, 15 Aug 2020 15:23:08 +0000
Message-ID: <95450.c674411010@nixpkgs.nixlore.dev>
In-Reply-To: <95450@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#issuecomment-674411010
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p nixpkgs-review --run "nixpkgs-review rev 5ef9d22ef19c26f1964050f16371146aeca6c35c"                                                                    
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/thiago/.cache/nixpkgs-review/rev-5ef9d22ef19c26f1964050f16371146aeca6c35c/nixpkgs 99d379c45c793c078af4bb5d6c85459f72b1f30b
Preparing worktree (detached HEAD 99d379c45c7)
HEAD is now at 99d379c45c7 Merge pull request #79874 from oxzi/tinycbor-v0.5.3
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-5ef9d22ef19c26f1964050f16371146aeca6c35c/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 5ef9d22ef19c26f1964050f16371146aeca6c35c
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-5ef9d22ef19c26f1964050f16371146aeca6c35c/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
vtk_9 (init at 9.0.1)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/rev-5ef9d22ef19c26f1964050f16371146aeca6c35c/build.nix
[2 built, 0.0 MiB DL]
1 package built:
vtk_9
```

Edit by @mweinelt: Added backticks to get a codeblock.
