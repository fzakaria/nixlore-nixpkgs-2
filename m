From: "munyari" <munyari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add python package deal
Date: Sun, 10 Apr 2022 13:44:22 +0000
Message-ID: <167911.c1094277971@nixpkgs.nixlore.dev>
In-Reply-To: <167911@nixpkgs.nixlore.dev>
References: <167911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167911#issuecomment-1094277971
X-GitHub-Login: munyari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my output after running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`:

```
HEAD is now at bb76f4bb893 Merge pull request #167594 from r-ryantm/auto-update/sslscan
Auto-merging pkgs/top-level/python-packages.nix
Automatic merge went well; stopped before committing as requested
1 package failed to build:
python39Packages.deal

$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /Users/panashe/.cache/nixpkgs-review/rev-e22b6a70b41c9d1e07d8178faa6722cf64da529b-3/nixpkgs bb76f4bb893f384b503bc6da9da63ca5853931e0
$ nix-env --option system x86_64-darwin -f /Users/panashe/.cache/nixpkgs-review/rev-e22b6a70b41c9d1e07d8178faa6722cf64da529b-3/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff e22b6a70b41c9d1e07d8178faa6722cf64da529b
$ nix-env --option system x86_64-darwin -f /Users/panashe/.cache/nixpkgs-review/rev-e22b6a70b41c9d1e07d8178faa6722cf64da529b-3/nixpkgs -qaP --xml --out-path --show-trace --meta
4 packages added:
python310Packages.deal (init at 4.21.1) python310Packages.vaa (init at 0.2.1) python39Packages.deal (init at 4.21.1) python39Packages.vaa (init at 0.2.1)

$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/panashe/.cache/nixpkgs-review/rev-e22b6a70b41c9d1e07d8178faa6722cf64da529b-3/build.nix
3 packages built:
python310Packages.deal python310Packages.vaa python39Packages.vaa

$ nix-shell /Users/panashe/.cache/nixpkgs-review/rev-e22b6a70b41c9d1e07d8178faa6722cf64da529b-3/shell.nix
$ git worktree prune
```

How can I see more about the `python39Packages.deal` build failure?
