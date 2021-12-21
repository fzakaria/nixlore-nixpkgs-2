From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomerium: 0.14.7 -> 0.15.7
Date: Tue, 21 Dec 2021 21:33:18 +0000
Message-ID: <138359.c999108207@nixpkgs.nixlore.dev>
In-Reply-To: <138359@nixpkgs.nixlore.dev>
References: <138359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138359#issuecomment-999108207
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full output:
```
LC_ALL=C nix run --impure github:NixOS/nixpkgs#nixpkgs-review pr 138359
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/138359/head:refs/nixpkgs-review/1
$ git worktree add /home/moritz/.cache/nixpkgs-review/pr-138359-6/nixpkgs 741de109d34f6cc8c1c6d6b0aee2599cff689e4b
Preparing worktree (detached HEAD 741de109d34)
Updating files: 100% (29344/29344), done.
HEAD is now at 741de109d34 Merge pull request #151593 from fabaff/bump-checkov
$ git merge --no-commit --no-ff 74560e35e5c8ada70bb170be352d8996160f7be3
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/moritz/.cache/nixpkgs-review/pr-138359-6/build.nix
error: builder for '/nix/store/bwyb5wshj1dycfc0wisnxmv1x49x9i1r-review-shell.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > patching sources
       > configuring
       > gn flags:
       > ERROR Can't find source root.
       > I could not find a ".gn" file in the current directory or any parent,
       > and the --root command-line argument was not specified.
       For full logs, run 'nix log /nix/store/bwyb5wshj1dycfc0wisnxmv1x49x9i1r-review-shell.drv'.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/138359

3 packages built:
envoy gn1924 pomerium

$ nix-shell /home/moritz/.cache/nixpkgs-review/pr-138359-6/shell.nix
```
