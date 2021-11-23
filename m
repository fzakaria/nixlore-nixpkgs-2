From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.moonscript: Correct package version to dev-1
Date: Tue, 23 Nov 2021 15:13:36 +0000
Message-ID: <147093.c976692575@nixpkgs.nixlore.dev>
In-Reply-To: <147093@nixpkgs.nixlore.dev>
References: <147093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147093#issuecomment-976692575
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I skipped it initially because AFAICT there aren't any downstream consumers of moonscript within nixpkgs. A run of nixpkgs-review has now confirmed this:
```
shados@dreamlogic[~/nixpkgs-pr (moonscript-correct-package-version ↩=)] λ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/shados/.cache/nixpkgs-review/rev-4a96192479dfeda6d21bb21664bcf027791ed7e8/nixpkgs 9c1e0e0244d978115924f77541eeb7dd2809022d
Preparing worktree (detached HEAD 9c1e0e0244d)
Updating files: 100% (29000/29000), done.
HEAD is now at 9c1e0e0244d Merge pull request #147117 from VergeDX/arcmenu
$ nix-env --option system x86_64-linux -f /home/shados/.cache/nixpkgs-review/rev-4a96192479dfeda6d21bb21664bcf027791ed7e8/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 4a96192479dfeda6d21bb21664bcf027791ed7e8
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/shados/.cache/nixpkgs-review/rev-4a96192479dfeda6d21bb21664bcf027791ed7e8/nixpkgs -qaP --xml --out-path --show-trace --meta
4 packages updated:
lua51Packages.moonscript (0.5.0-1 → 1) lua52Packages.moonscript (0.5.0-1 → 1) lua53Packages.moonscript (0.5.0-1 → 1) luajitPackages.moonscript (2.1.0-2021-10-27-moonscript-0.5.0-1 → 2.1.0-2021-10-27-moonscript-dev-1)
```
