From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: unstable-2023-02-08 -> unstable-2023-03-18
Date: Tue, 21 Mar 2023 11:41:15 +0000
Message-ID: <222217.c1477689188@nixpkgs.nixlore.dev>
In-Reply-To: <222217@nixpkgs.nixlore.dev>
References: <222217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222217#issuecomment-1477689188
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't built this package using `nix-review` without the `--eval local` (it defaults to "ofborg" it seems.)

Works fine and now the version in the first line of the register command is "unstable-2023-03-18". To me this looks good.

```bash
λ nix-review pr 222217 --eval local
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/222217/head:refs/nixpkgs-review/1
$ git worktree add /home/benny/.cache/nixpkgs-review/pr-222217-7/nixpkgs 3d50e8355068c139197870753528954887656ccf
Preparing worktree (detached HEAD 3d50e835506)
Updating files: 100% (34056/34056), done.
HEAD is now at 3d50e835506 Merge pull request #222287 from zendo/update/musicfox
$ nix-env --option system x86_64-linux -f /home/benny/.cache/nixpkgs-review/pr-222217-7/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff daf33aca55f06d5f8cab69b904ad36b4916c0416
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/benny/.cache/nixpkgs-review/pr-222217-7/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
gitea-actions-runner (2023-02-08 → 2023-03-18)

$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/benny/.cache/nixpkgs-review/pr-
222217-7/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/222217

1 package built:
gitea-actions-runner
```
