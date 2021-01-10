From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Sun, 10 Jan 2021 16:29:46 +0000
Message-ID: <107182.c757503560@nixpkgs.nixlore.dev>
In-Reply-To: <107182@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#issuecomment-757503560
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force-pushed to change stdenv.lib -> lib per 108938 (on the topic of deprecating `stdenv.lib` use in nixpkgs; intentionally incomplete mention to avoid cluttering that issue).

fresh nixpkgs-review:
```console
$ nix run nixpkgs#nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /Users/abathur/.cache/nixpkgs-review/rev-8a4a6b631d135f558fd99ff1cdf4a31e46b3150a/nixpkgs 51894963cbdc41f0cd8f571b7bcf79437d940355
Preparing worktree (detached HEAD 51894963cbd)
Updating files: 100% (23867/23867), done.
HEAD is now at 51894963cbd Merge pull request #89775 from numinit/update-androidenv
$ nix-env -f /Users/abathur/.cache/nixpkgs-review/rev-8a4a6b631d135f558fd99ff1cdf4a31e46b3150a/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 8a4a6b631d135f558fd99ff1cdf4a31e46b3150a
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /Users/abathur/.cache/nixpkgs-review/rev-8a4a6b631d135f558fd99ff1cdf4a31e46b3150a/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
bashup-events32 (init at 2019-07-27) bashup-events44 (init at 2020-04-04)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/abathur/.cache/nixpkgs-review/rev-8a4a6b631d135f558fd99ff1cdf4a31e46b3150a/build.nix
2 packages built:
bashup-events32 bashup-events44
```
